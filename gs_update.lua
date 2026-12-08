--[[
gs_update.lua - GearSwap module: //gs update (download the newest GearSwap release from GitHub and reload)

  //gs update            newer release on GitHub? download the changed files, install them, reload GearSwap.
  //gs update check      only say which release GitHub has.
  //gs update force      install GitHub's release even if it is the same or older, and also replace
                         job files in data/ that were edited on this PC (repair / resync).
  //gs update previous   go back to the release before yours.
  //gs update 1.0.14     install that exact release.
  //gs update list       the releases you can pick.
  //gs update findall    only share findAll exports (data/export_findall <-> GitHub), no release update.

  Repo: https://github.com/thrydwolfvalefor/gearswap
    main          - the newest release.
    v<version>    - a branch per release, e.g. v1.0.14.

  A release is the whole GearSwap addon (core files, libs, gear, templates, ...) plus the job files
  in data/ (Shadowhammer_*, Mythrandiir_*, and later Vayne / Scracheebrat files) and their notes.

  What it does:
    1. Reads manifest.txt: "version=X" plus one "file=<bytes> <adler32> <path>" line per file.
    2. Compares each file with the copy on this PC (size + checksum) and downloads only the ones
       that differ. Each download is checked: exact size, same checksum, .lua files must compile.
       Nothing is written until every download has passed (GitHub's raw files are cached for a few
       minutes after a release - an old copy is refused, try again later).
    3. A job file in data/ that was edited on this PC since the last update (it no longer matches
       the release you installed) is KEPT and reported, unless you use force. On a PC's very
       first //gs update there is no installed release to compare with, so the release copies
       replace the old ones (backed up as below).
    4. Writes: each replaced file is first copied to
       data/backups/update v<old> <date time>/<path>. If a write fails, everything already
       written is put back. manifest.txt is written last (it records the installed release).
    5. Reloads GearSwap; afterwards one line says "Updated and reloaded - GearSwap release vX (was vY)."

  Never touched: data/backups/, data/export/, data/export_findall/, releases/, github_token.txt,
  and any file the release doesn't list (your own job files stay as they are). Files are never deleted.

  findAll exports (runs FIRST, before the release update; //gs update findall runs only this part):
    data/export_findall/<Name>.lua holds the newest known findAll data for each character in
    FINDALL_CHARS, shared between PCs through the "findall-data" branch of the same GitHub repo.
    Each copy starts with a stamp line:  -- export_findall <Name> saved <epoch> (<UTC date>) on <PC>
      1. The character you are logged in as: findAll keeps that file current while you play, so it
         is the newest copy anywhere. If it differs from export_findall (or from GitHub's copy), it is
         copied into export_findall with the time now.
         Other characters' findAll files on this PC are only copied if export_findall has nothing for
         them yet, stamped "saved 0" (unknown age) - any dated copy beats them.
      2. Each export_findall file is compared with GitHub's copy: GitHub newer -> downloaded here;
         this PC newer -> uploaded. Uploading needs a GitHub token in GearSwap/github_token.txt
         (classic token with public_repo scope, or a fine-grained token with Contents read/write on
         this repo). Without it this PC only downloads. The token file never goes into a release.
    If GitHub can't be reached, the export step reports it and the release update still runs.
]]

local M = { version = '1.1.0' }

local REPO = 'thrydwolfvalefor/gearswap'
local REPO_RAW = 'https://raw.githubusercontent.com/' .. REPO .. '/'
local BRANCH = 'main'
local VERSION_LIST_URLS = {
    'https://api.github.com/repos/' .. REPO .. '/branches?per_page=100',
    'https://api.github.com/repos/' .. REPO .. '/tags?per_page=100',
}
local MIN_VERSION = '1.0.14'       -- the first release with //gs update
local MANIFEST = 'manifest.txt'
local TIMEOUT_SECONDS = 15
local NOTIFY_FILE = 'update_notify.txt'

-- findAll export sharing
local FINDALL_CHARS = { 'Shadowhammer', 'Mythrandiir', 'Scracheebrat', 'Vayne' }
local FINDALL_BRANCH = 'findall-data'
local EXPORT_DIR = 'data/export_findall/'          -- in GearSwap
local REMOTE_DIR = 'export_findall/'               -- in the findall-data branch
local TOKEN_FILE = 'github_token.txt'              -- GearSwap root, never released
local API_CONTENTS = 'https://api.github.com/repos/' .. REPO .. '/contents/'

local COLOR = { info = 207, ok = 158, err = 167 }
local function say(s) windower.add_to_chat(COLOR.info, 'GearSwap: ' .. s) end
local function err(s) windower.add_to_chat(COLOR.err, 'GearSwap: ' .. s) end

local function path(rel) return windower.addon_path .. rel end

local function read_file(p)
    local f = io.open(p, 'rb')
    if not f then return nil end
    local s = f:read('*a')
    f:close()
    return s
end

local function write_file(p, content)
    local f, e = io.open(p, 'wb')
    if not f then return false, e end
    local ok, werr = f:write(content)
    f:close()
    if not ok then return false, werr end
    return true
end

-- Relative paths only, no "..", nothing in the folders we never touch, known kinds of file.
local NEVER = { 'data/backups/', 'data/export/', 'data/export_findall/', 'releases/', 'backup/' }
local function is_safe_path(rel)
    if rel == '' or rel:find('\\', 1, true) or rel:find(':', 1, true) or rel:find('%.%.')
       or rel:sub(1, 1) == '/' or rel:find('//', 1, true) then return false end
    local low = rel:lower()
    for _, p in ipairs(NEVER) do
        if low:sub(1, #p) == p then return false end
    end
    if low == NOTIFY_FILE or low == TOKEN_FILE or low:match('github_token') then return false end
    return low:match('%.lua$') or low:match('%.md$') or low:match('%.txt$')
        or low:match('%.xlsx$') or low:match('%.gitignore$')
end

-- Adler-32 (plain arithmetic, no bit library needed). Returned as 8 hex digits.
local function adler32(s)
    local a, b = 1, 0
    local byte = string.byte
    local n, i = #s, 1
    while i <= n do
        local j = math.min(i + 3799, n)     -- 3800 bytes keeps b well inside a double's exact range
        for k = i, j do
            a = a + byte(s, k)
            b = b + a
        end
        a, b = a % 65521, b % 65521
        i = j + 1
    end
    return string.format('%08x', b * 65536 + a)
end
M.adler32 = adler32

-- "1.0.9" vs "1.0.14" -> -1 / 0 / 1
local function ver_cmp(a, b)
    local pa, pb = {}, {}
    for n in tostring(a):gmatch('%d+') do pa[#pa + 1] = tonumber(n) end
    for n in tostring(b):gmatch('%d+') do pb[#pb + 1] = tonumber(n) end
    for i = 1, math.max(#pa, #pb) do
        local x, y = pa[i] or 0, pb[i] or 0
        if x ~= y then return x < y and -1 or 1 end
    end
    return 0
end

-- Spaces etc. in file names -> %20 (paths keep their slashes).
local function url_path(rel)
    return (rel:gsub('[^%w%-%._~/]', function(c) return string.format('%%%02X', c:byte()) end))
end

-- HTTPS request with Windower's LuaSec. Returns body, nil, code on 200/201;
-- nil, error text, code (number or nil) otherwise.
local function http_request(method, url, body, extra_headers)
    local ok_https, https = pcall(require, 'ssl.https')
    if not ok_https or not https then
        return nil, 'LuaSec (ssl.https) is not available in this Windower install'
    end
    local ltn12 = require('ltn12')
    pcall(function() https.TIMEOUT = TIMEOUT_SECONDS end)
    pcall(function() require('socket.http').TIMEOUT = TIMEOUT_SECONDS end)
    local chunks = {}
    local full = url
    if method == 'GET' then
        full = url .. (url:find('?', 1, true) and '&' or '?') .. 't=' .. os.time()
    end
    local headers = { ['Cache-Control'] = 'no-cache', ['User-Agent'] = 'GearSwap-Windower' }
    for k, v in pairs(extra_headers or {}) do headers[k] = v end
    local req = {
        url = full,
        method = method,
        sink = ltn12.sink.table(chunks),
        protocol = 'any',
        options = 'all',
        verify = 'none',
        headers = headers,
    }
    if body then
        headers['Content-Length'] = tostring(#body)
        req.source = ltn12.source.string(body)
    end
    local ok, r1, code = pcall(https.request, req)
    if not ok then return nil, tostring(r1) end
    if r1 == nil then return nil, tostring(code) end
    if code ~= 200 and code ~= 201 then return nil, 'HTTP ' .. tostring(code), code end
    return table.concat(chunks), nil, code
end

local function http_get(url)
    local b, e = http_request('GET', url)
    return b, e
end

local function parse_manifest(text)
    local m = { files = {}, by_path = {} }
    for line in (text .. '\n'):gmatch('([^\r\n]*)\r?\n') do
        local v = line:match('^%s*version%s*=%s*([%d%.]+)%s*$')
        if v then m.version = v end
        local size, sum, rel = line:match('^%s*file%s*=%s*(%d+)%s+(%x%x%x%x%x%x%x%x)%s+(.-)%s*$')
        if rel and rel ~= '' then
            local f = { path = rel, size = tonumber(size), sum = sum:lower() }
            m.files[#m.files + 1] = f
            m.by_path[rel] = f
        end
    end
    if not m.version then return nil, 'manifest.txt has no version line' end
    if #m.files == 0 then return nil, 'manifest.txt lists no files' end
    return m
end

-- The release installed on this PC (from the local manifest.txt), or nil.
local function local_manifest()
    local text = read_file(path(MANIFEST))
    if not text then return nil end
    return (parse_manifest(text))
end

local function installed_version()
    local m = local_manifest()
    return m and m.version or '0'
end
M.installed_version = installed_version

-- Create every folder on the way to rel (rel is a file path).
local function ensure_dirs(rel)
    local so_far = ''
    for part in rel:gmatch('([^/]+)/') do
        so_far = so_far .. part .. '/'
        local full = path(so_far)
        local exists = false
        pcall(function() exists = windower.dir_exists(full) end)
        if not exists then pcall(windower.create_dir, full) end
    end
end

local function is_job_file(rel)
    return rel:lower():sub(1, 5) == 'data/'
end

-- Released versions on GitHub (branches / tags v<version>), newest first.
local function fetch_versions()
    local list, seen, read_any, last_err = {}, {}, false, nil
    for _, url in ipairs(VERSION_LIST_URLS) do
        local body, e = http_get(url)
        if body then
            read_any = true
            for name in body:gmatch('"name"%s*:%s*"v(%d+%.[%d%.]*%d)"') do
                if not seen[name] and ver_cmp(name, MIN_VERSION) >= 0 then
                    seen[name] = true
                    list[#list + 1] = name
                end
            end
        else
            last_err = e
        end
    end
    if not read_any then return nil, last_err end
    table.sort(list, function(a, b) return ver_cmp(a, b) > 0 end)
    return list
end

local function pick_version(want)
    local list, e = fetch_versions()
    if not list then return nil, 'could not read the release list from GitHub (' .. tostring(e) .. ')' end
    if #list == 0 then return nil, 'GitHub has no releases yet' end
    local current = installed_version()
    if want == 'previous' then
        for _, v in ipairs(list) do
            if ver_cmp(v, current) < 0 then return v end
        end
        return nil, 'no release older than v' .. current .. ' to go back to (oldest you can pick: v' .. list[#list] .. ')'
    end
    for _, v in ipairs(list) do
        if v == want then return v end
    end
    if ver_cmp(want, MIN_VERSION) < 0 then
        return nil, 'v' .. want .. ' is older than v' .. MIN_VERSION .. ', the first release with //gs update'
    end
    return nil, 'no release v' .. want .. ' on GitHub. Releases: ' .. table.concat(list, ', ')
end

local function do_update(mode, ref, pinned)
    local current = installed_version()
    local base = REPO_RAW .. ref .. '/'
    say('Update: checking GitHub (' .. REPO .. ', ' .. ref .. ')...')
    local text, e = http_get(base .. MANIFEST)
    if not text then err('Update: could not read manifest.txt from GitHub (' .. tostring(e) .. ').'); return end
    local man, perr = parse_manifest(text)
    if not man then err('Update: ' .. perr .. '.'); return end
    local cmp = ver_cmp(man.version, current)
    local force = (mode == 'force')
    if pinned then
        if cmp == 0 and not force then
            say('Update: you already have release v' .. current .. '. //gs update force ' .. man.version .. ' reinstalls it.')
            return
        end
        say('Update: installing release v' .. man.version .. ' (you have v' .. current .. ').')
    elseif mode == 'check' then
        if cmp > 0 then
            say('Update: release v' .. man.version .. ' is on GitHub (you have v' .. current .. '). //gs update installs it.')
        elseif cmp == 0 then
            say('Update: you have the newest release (v' .. current .. ').')
        else
            say('Update: GitHub has v' .. man.version .. ', older than yours (v' .. current .. ').')
        end
        return
    elseif cmp <= 0 and not force then
        say('Update: already up to date (release v' .. current .. (cmp < 0 and (', GitHub has v' .. man.version) or '') .. '). //gs update force installs GitHub\'s copy anyway.')
        return
    end

    -- Which files differ from this PC's copies?
    local prev = local_manifest()
    local todo, kept, same = {}, {}, 0
    for _, f in ipairs(man.files) do
        if not is_safe_path(f.path) then
            err('Update: manifest.txt names an unexpected file "' .. f.path .. '" - update cancelled, nothing changed.')
            return
        end
        if f.path ~= MANIFEST then
            local old = read_file(path(f.path))
            local old_sum = old and adler32(old)
            if old and #old == f.size and old_sum == f.sum then
                same = same + 1
            else
                -- A job file edited on this PC since the last update: keep it unless forced.
                -- (First update on a PC = no local manifest yet: the release copies win, with backups.)
                local p = prev and prev.by_path[f.path]
                local edited_here = old and prev and is_job_file(f.path) and
                    (not p or #old ~= p.size or old_sum ~= p.sum)
                if edited_here and not force then
                    kept[#kept + 1] = f.path
                else
                    todo[#todo + 1] = { f = f, old = old }
                end
            end
        end
    end

    -- Download and check everything before writing anything.
    if #todo > 0 then
        say('Update: downloading ' .. #todo .. ' changed file(s) of ' .. (#man.files - 1) .. '...')
    end
    for _, t in ipairs(todo) do
        local f = t.f
        local body, derr = http_get(base .. url_path(f.path))
        if not body then err('Update: could not download ' .. f.path .. ' (' .. tostring(derr) .. ') - nothing changed.'); return end
        if #body ~= f.size or adler32(body) ~= f.sum then
            err('Update: ' .. f.path .. ' does not match manifest.txt (' .. #body .. ' bytes, expected ' .. f.size ..
                ') - GitHub may still be serving an older copy. Nothing changed; try again in a few minutes.')
            return
        end
        if f.path:lower():match('%.lua$') then
            local chunk, cerr = loadstring(body, f.path)
            if not chunk then err('Update: ' .. f.path .. ' does not compile (' .. tostring(cerr) .. ') - nothing changed.'); return end
        end
        t.body = body
    end

    -- Back up, then write. A failed write puts back what was written. manifest.txt goes last.
    local backup_dir = 'data/backups/update v' .. current .. ' ' .. os.date('%Y-%m-%d %H%M') .. '/'
    local written = {}
    local function roll_back()
        for _, w in ipairs(written) do
            if w.old then write_file(path(w.path), w.old) else os.remove(path(w.path)) end
        end
        err('Update: cancelled - ' .. #written .. ' file(s) already written were put back.')
    end
    for _, t in ipairs(todo) do
        if t.old then
            ensure_dirs(backup_dir .. t.f.path)
            local ok, berr = write_file(path(backup_dir .. t.f.path), t.old)
            if not ok then err('Update: could not back up ' .. t.f.path .. ' (' .. tostring(berr) .. ').'); roll_back(); return end
        end
        ensure_dirs(t.f.path)
        local ok, werr = write_file(path(t.f.path), t.body)
        if not ok then err('Update: could not write ' .. t.f.path .. ' (' .. tostring(werr) .. ').'); roll_back(); return end
        written[#written + 1] = { path = t.f.path, old = t.old }
    end
    local ok, werr = write_file(path(MANIFEST), text)
    if not ok then err('Update: could not write manifest.txt (' .. tostring(werr) .. ').'); roll_back(); return end

    for _, k in ipairs(kept) do
        say('Update: kept your ' .. k .. ' (edited on this PC since the last update). //gs update force replaces it; GitHub\'s copy is in v' .. man.version .. '.')
    end
    say('Update: release v' .. man.version .. ' installed (' .. #written .. ' file(s) changed, ' .. same .. ' already current' ..
        (#written > 0 and (', old copies in ' .. backup_dir) or '') .. ') - reloading...')
    write_file(path(NOTIFY_FILE), current)
    coroutine.schedule(function() windower.send_command('lua r gearswap') end, 0.5)
end

----------------------------------------------------------------------------------------------
-- findAll export sharing (data/export_findall <-> GitHub findall-data branch)
----------------------------------------------------------------------------------------------
local B64 = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/'
local B64_INDEX = {}
for i = 1, 64 do B64_INDEX[B64:sub(i, i)] = i - 1 end

local function b64_encode(s)
    local out, n = {}, #s
    for i = 1, n, 3 do
        local a, b, c = s:byte(i, i + 2)
        local v = a * 65536 + (b or 0) * 256 + (c or 0)
        local c1 = math.floor(v / 262144) % 64
        local c2 = math.floor(v / 4096) % 64
        local c3 = math.floor(v / 64) % 64
        local c4 = v % 64
        out[#out + 1] = B64:sub(c1 + 1, c1 + 1) .. B64:sub(c2 + 1, c2 + 1) ..
            (b and B64:sub(c3 + 1, c3 + 1) or '=') .. (c and B64:sub(c4 + 1, c4 + 1) or '=')
    end
    return table.concat(out)
end
M.b64_encode = b64_encode

local function b64_decode(s)
    s = s:gsub('[^%w%+/=]', '')
    local out = {}
    for i = 1, #s, 4 do
        local q = s:sub(i, i + 3)
        local v, pad = 0, 0
        for j = 1, 4 do
            local ch = q:sub(j, j)
            if ch == '=' or ch == '' then pad = pad + 1; v = v * 64
            else v = v * 64 + (B64_INDEX[ch] or 0) end
        end
        local b1 = math.floor(v / 65536) % 256
        local b2 = math.floor(v / 256) % 256
        local b3 = v % 256
        out[#out + 1] = string.char(b1)
        if pad < 2 then out[#out + 1] = string.char(b2) end
        if pad < 1 then out[#out + 1] = string.char(b3) end
    end
    return table.concat(out)
end
M.b64_decode = b64_decode

local function json_escape(s)
    return (s:gsub('[%c"\\]', function(c)
        if c == '"' then return '\\"' elseif c == '\\' then return '\\\\'
        elseif c == '\n' then return '\\n' elseif c == '\r' then return '\\r' elseif c == '\t' then return '\\t' end
        return string.format('\\u%04x', c:byte())
    end))
end

-- "-- export_findall <Name> saved <epoch> (...) on <PC>\n<findAll file>" -> epoch, body, line
local function split_stamp(text)
    if not text then return nil end
    local line, rest = text:match('^(%-%- export_findall [^\n]*)\n(.*)$')
    if line then
        return tonumber(line:match(' saved (%d+)')) or 0, rest, line
    end
    return 0, text, nil                 -- no stamp = unknown age
end
M.split_stamp = split_stamp

local function make_stamp(name, epoch, pc)
    local when = epoch > 0 and os.date('!%Y-%m-%d %H:%M:%S UTC', epoch) or 'unknown time'
    return '-- export_findall ' .. name .. ' saved ' .. epoch .. ' (' .. when .. ') on ' .. (pc or '?')
end

local function stamp_text(epoch)
    return epoch > 0 and os.date('%Y-%m-%d %H:%M', epoch) or 'unknown age'
end

local function pc_name()
    local n = os.getenv and os.getenv('COMPUTERNAME')
    return (n and n ~= '') and n or 'this PC'
end

local function read_token()
    local t = read_file(path(TOKEN_FILE))
    if not t then return nil end
    t = t:match('^%s*(%S+)%s*$')
    return t
end

local function findall_data_path(name)
    local base = windower.windower_path and (windower.windower_path .. 'addons/findAll/data/')
        or (windower.addon_path .. '../findAll/data/')
    return base .. name .. '.lua'
end

-- A findAll data file must compile and start with "return".
local function valid_findall(body)
    if not body or not body:match('^%s*return%s*{') then return false end
    local chunk = loadstring(body, 'findall')
    return chunk ~= nil
end

-- GitHub's copy: {sha=, epoch=, body=, line=} or false (none yet) or nil, err (could not read)
local function remote_get(name, token)
    local url = API_CONTENTS .. REMOTE_DIR .. name .. '.lua?ref=' .. FINDALL_BRANCH
    local hdr = { Accept = 'application/vnd.github+json' }
    if token then hdr.Authorization = 'token ' .. token end
    local body, e, code = http_request('GET', url, nil, hdr)
    if not body then
        if code == 404 then return false end
        return nil, e
    end
    local sha = body:match('"sha"%s*:%s*"(%x+)"')
    local content = body:match('"content"%s*:%s*"(.-)"')
    if not sha or not content then return nil, 'unexpected reply from GitHub' end
    local text = b64_decode((content:gsub('\\n', '')))
    local epoch, b, line = split_stamp(text)
    return { sha = sha, epoch = epoch, body = b, line = line, text = text }
end

local function remote_put(name, text, sha, token)
    local url = API_CONTENTS .. REMOTE_DIR .. name .. '.lua'
    local msg = 'export_findall: ' .. name .. ' from ' .. pc_name() .. ' ' .. os.date('!%Y-%m-%d %H:%M UTC')
    local json = '{"message":"' .. json_escape(msg) .. '","branch":"' .. FINDALL_BRANCH .. '","content":"' ..
        b64_encode(text) .. '"' .. (sha and (',"sha":"' .. sha .. '"') or '') .. '}'
    local hdr = { Accept = 'application/vnd.github+json', Authorization = 'token ' .. token,
                  ['Content-Type'] = 'application/json' }
    local body, e = http_request('PUT', url, json, hdr)
    if not body then return false, e end
    return true
end

local function sync_findall()
    local me = nil
    pcall(function()
        local p = windower.ffxi.get_player()
        me = p and p.name
    end)
    local token = read_token()
    local now = os.time()
    local pc = pc_name()
    local lines, problems = {}, 0
    for _, name in ipairs(FINDALL_CHARS) do
        local exp_rel = EXPORT_DIR .. name .. '.lua'
        local exp_text = read_file(path(exp_rel))
        local e_epoch, e_body = split_stamp(exp_text)
        local fa = read_file(findall_data_path(name))
        if fa and not valid_findall(fa) then fa = nil end

        local remote, rerr = remote_get(name, token)
        if remote == nil then problems = problems + 1 end

        -- 1. local findAll -> export_findall
        local status = nil
        local live = (fa ~= nil and name == me)     -- logged in here: this data is the newest anywhere
        if live then
            local differs = (e_body ~= fa) or (remote and remote.body ~= fa)
            if differs then
                -- stamp past GitHub's copy too, so a PC whose clock runs ahead can't beat live data
                local epoch = math.max(now, (remote and remote.epoch or 0) + 1)
                ensure_dirs(exp_rel)
                exp_text = make_stamp(name, epoch, pc) .. '\n' .. fa
                write_file(path(exp_rel), exp_text)
                e_epoch, e_body = epoch, fa
                status = 'copied from findAll (logged in here)'
            end
        elseif fa and not exp_text then
            ensure_dirs(exp_rel)
            exp_text = make_stamp(name, 0, pc) .. '\n' .. fa
            write_file(path(exp_rel), exp_text)
            e_epoch, e_body = 0, fa
            status = 'copied from findAll (age unknown)'
        end

        -- 2. export_findall <-> GitHub
        if remote == nil then
            lines[#lines + 1] = name .. ': ' .. (status and (status .. '; ') or '') .. 'GitHub not checked (' .. tostring(rerr) .. ')'
        elseif remote and exp_text and remote.body == e_body then
            lines[#lines + 1] = name .. ': ' .. (status and (status .. '; ') or '') .. 'same as GitHub (' .. stamp_text(math.max(e_epoch, remote.epoch)) .. ')'
        elseif remote and not live and (not exp_text or remote.epoch > e_epoch) then
            if valid_findall(remote.body) then
                ensure_dirs(exp_rel)
                write_file(path(exp_rel), remote.text)
                lines[#lines + 1] = name .. ': downloaded newer copy from GitHub (' .. stamp_text(remote.epoch) .. ')'
            else
                problems = problems + 1
                lines[#lines + 1] = name .. ': GitHub copy is not a valid findAll file - kept yours'
            end
        elseif exp_text then
            -- this PC is newer (or GitHub has none)
            if not token then
                lines[#lines + 1] = name .. ': ' .. (status and (status .. '; ') or '') .. 'newer here (' .. stamp_text(e_epoch) .. ') - not uploaded: no ' .. TOKEN_FILE
            else
                local ok, perr = remote_put(name, exp_text, remote and remote.sha or nil, token)
                if ok then
                    lines[#lines + 1] = name .. ': ' .. (status and (status .. '; ') or '') .. 'uploaded to GitHub (' .. stamp_text(e_epoch) .. ')'
                else
                    problems = problems + 1
                    lines[#lines + 1] = name .. ': ' .. (status and (status .. '; ') or '') .. 'upload failed (' .. tostring(perr) .. ')'
                end
            end
        else
            lines[#lines + 1] = name .. ': no findAll data on this PC or GitHub yet'
        end
    end
    say('findAll exports: ' .. table.concat(lines, ' | '))
    if problems > 0 then err('findAll exports: ' .. problems .. ' problem(s) above - the release update continues.') end
end
M.sync_findall = sync_findall

local function run_sync()
    local ok, e = pcall(sync_findall)
    if not ok then err('findAll exports: failed (' .. tostring(e) .. ') - the release update continues.') end
end

-- args = the words after "update"
function M.command(args)
    local sub, want = '', nil
    for _, a in ipairs(args) do
        a = tostring(a):lower()
        if a == 'help' then
            say('//gs update - first shares findAll exports (data/export_findall <-> GitHub), then installs the newest GearSwap release (addon + job files) and reloads. check = only compare; force = install even if not newer and replace job files edited here; previous = back to the release before yours; <version> = that release; list = releases you can pick; findall = only the findAll export step. data/backups, data/export and data/export_findall are never touched by the release update.')
            return
        elseif a == 'findall' or a == 'export' or a == 'exports' then
            run_sync()
            return
        elseif a == 'list' or a == 'versions' then
            local list, e = fetch_versions()
            if not list then err('Update: could not read the release list from GitHub (' .. tostring(e) .. ').')
            elseif #list == 0 then say('Update: no releases on GitHub yet.')
            else say('Update: releases you can pick (newest first): ' .. table.concat(list, ', ') .. '. You have v' .. installed_version() .. '.') end
            return
        elseif a == 'check' or a == 'force' then
            sub = a
        elseif a == 'previous' or a == 'prev' or a == 'back' then
            want = 'previous'
        elseif a:match('^v?%d+%.[%d%.]*%d$') then
            want = a:gsub('^v', '')
        else
            err('Update: unknown option "' .. a .. '" - use //gs update [check|force|previous|<version>|list].')
            return
        end
    end
    if want and sub == 'check' then err('Update: check compares with the newest release - use //gs update list to see the releases.'); return end
    run_sync()      -- findAll exports first, before anything else
    local ok, e
    if want then
        local v, why = pick_version(want)
        if not v then err('Update: ' .. why .. '.'); return end
        ok, e = pcall(do_update, sub, 'v' .. v, true)
    else
        ok, e = pcall(do_update, sub, BRANCH)
    end
    if not ok then err('Update: failed (' .. tostring(e) .. ') - nothing was reloaded.') end
end

-- After an update's reload: one line saying what changed.
do
    local old = read_file(path(NOTIFY_FILE))
    if old then
        os.remove(path(NOTIFY_FILE))
        old = old:match('^%s*(.-)%s*$')
        coroutine.schedule(function()
            windower.add_to_chat(COLOR.ok, 'GearSwap: Updated and reloaded - GearSwap release v' .. installed_version() ..
                ((old ~= '' and old ~= '0') and (' (was v' .. old .. ')') or '') .. '.')
        end, 1)
    end
end

return M

--[[ Changelog (gs_update.lua)
  1.0.0 (GearSwap release 1.0.14) - //gs update [check|force|previous|<version>|list] from
        github.com/thrydwolfvalefor/gearswap (main + v<version> branches). manifest.txt with
        size + Adler-32 per file, only changed files downloaded, size / checksum / compile checks,
        job files edited on this PC kept unless forced, backups to data/backups/update v<old> <date>/,
        roll back on a failed write, reload + "Updated and reloaded" line.
  1.1.0 (GearSwap release 1.0.15) - findAll exports, run first on every //gs update (and alone with
        //gs update findall): data/export_findall/<Name>.lua for Shadowhammer, Mythrandiir,
        Scracheebrat, Vayne, stamped with when / which PC. The logged-in character's findAll file
        is copied (newest anywhere); others only seed an empty slot ("age unknown"). Newest stamp
        wins against GitHub's findall-data branch: download if GitHub is newer, upload (contents API,
        token in github_token.txt) if this PC is newer. export_findall and the token file are never
        part of a release.
]]
