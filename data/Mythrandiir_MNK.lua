include('organizer-lib')

--[[
============================================================
MYTHRANDIIR_MNK GearSwap file v1.00
v1.00 First MNK file for Mythrandiir, built on Mythrandiir_DRG.lua v1.04 (same
      commands: gs c TP / DT / charm / doom / unlock / weapon / th). Sets from
      Myth's findAll gear log saved 2026-12-24 (WS stats from BG Wiki).
        gs c weapon -- cycle: None (default, never touches main/sub) ->
                       Karambit -> Dragon Fangs
      TP: Malignance hands / legs / feet (Store TP+31, DT-16, Physical damage limit)
      with Anchor. Crown +4 (Crit+8) and Anch. Cyclas +4 (Crit damage+8). Crits count
      double here: Karambit gives Store TP+50 on every critical auto-attack.
      Gear haste is 28 (cap 25) without a haste belt, so the belt slot is free for stats.
      WS: MNK weapon skills are multi-hit and carry their fTP to every hit, while Weapon
      skill damage only counts on the first hit. So Fotia Gorget + Fotia Belt everywhere,
      and STR / DEX rings over Karieyh.
        Asuran Fists (8 hits, Karambit +50% on every hit): TP only changes accuracy,
          so STR ear, no Moonshade.
        Shijin Spiral (DEX 85%): Ramuh Ring, Thunder Pearl x2, DEX cape.
        Everything else (Howling, Raging, Tornado, Dragon Kick, Victory Smite):
          Moonshade Earring; Flame Pearl instead at 2900+ TP.
      Footwork up: feet = Anch. Gaiters +4 (Kick Attacks+10, Kicks Attack+120).
      Boost up: waist = Ask Sash (Regain+200 while Boost is active). Neither one
      overrides the DT set.
      Reive Mark: Ygnas's Resolve +1 only on the 2-3 hit WSs; on the 4-8 hit ones Fotia
      is as good or better.
      Earrings / rings stay on one side in every set (Mark's rule, 2026-12-19). The items
      seen on both sides (Chirich Ring +1, Flame Pearl, Thunder Pearl) are owned twice.
============================================================



============================================================
ALL GEAR (reference only — not equipped directly, for building
the Sets below). Update this list as gear is upgraded/replaced.
============================================================
main:       Karambit (DMG+180, STR/DEX/VIT+20, Asuran Fists +50%, crits give STP+50),
            Dragon Fangs (DMG+188 Delay+126 DEX+30, Dragon Blow; in sack - move to use),
            Oatixur (DMG+141, old)
ammo:       Oshasha's Treatise (Acc/Atk+5 WSD+3), Falcon Eye (Acc+13 DEX+3)

head="Anchor. Crown +4",       -- STR+33 DEX+35 Acc+57 Crit+8 Haste+8 Focus+21
body="Anch. Cyclas +4",        -- STR+39 DEX+40 Acc+65 Crit damage+8 Haste+4 Chakra+66
hands="Anch. Gloves +4",       -- STR+28 DEX+49 Acc+58 WSD+12 Haste+5 Boost+9 Subtle Blow+11
hands="Malignance Gloves",     -- STP+12 DT-5 PDL+4 Acc+50 Haste+4
legs="Anch. Hose +4",          -- STR+42 VIT+29 Acc+59 Counter+6 Haste+6
legs="Malignance Tights",      -- STP+10 DT-7 PDL+5 Acc+50 Haste+9
legs="Hiza. Hizayoroi +2",     -- STR+50 VIT+32 Atk+27 WSD+7 (on storage slip 23, not used yet)
feet="Anch. Gaiters +4",       -- STR+24 DEX+35 Acc+56 Kick Attacks+10 Kicks Attack+120 Haste+4
feet="Malignance Boots",       -- STP+9 DT-4 PDL+2 Acc+50 DEX+40 Haste+3

neck="Rep. Plat. Medal",       -- STR+10 Attack+30
neck="Fotia Gorget",           -- WS latent (fTP / WS accuracy)
neck="Elite Royal Collar",     -- DT-5
neck="Ygnas's Resolve +1",     -- WSD+25% (Reives only)

waist="Cornelia's Belt",       -- STR+10 Haste+10 Counter+5
waist="Black Belt",            -- STR+7 Haste+12 Subtle Blow+5 PDT-5
waist="Fotia Belt",            -- WS latent
waist="Ask Sash",              -- Boost: Regain+200, WSD+5
waist="Plat. Mog. Belt",       -- DT-3 HP+10% MEva+15

xxx_ear="Moonshade Earring" (TP Bonus +250), "Steelflash Earring" (Acc+8 STP+1),
        "Tantra Earring" (Kick Attacks+1), "Flame Pearl" x2 (STR+3), "Thunder Pearl" x2 (DEX+3),
        "Ethereal Earring" (Atk+5), "Infused Earring" (Regen+1)

xxx_ring="Chirich Ring +1" x2 (STP+6 Acc+10 Subtle Blow+10), "Ifrit Ring" x2 (STR+8),
         "Ephramad's Ring" (STR/DEX/AGI+10 Acc/Atk+20 PDL+10), "Ramuh Ring" x2 (DEX+8),
         "Karieyh Ring +1" (WSD+4 Regain+5), "Murky Ring" (DT-10)

back="Segomo's Mantle" (TP)    -- DEX+25 Acc/Atk+19 STP+10 Kick Attacks+10
back="Segomo's Mantle" (WS)    -- STR+20 Acc+30 Atk+20 WSD+10% Kick Attacks+10

============================================================
NEXT GEAR TO GET FOR MNK (easiest -> hardest)
============================================================
 1. Hiza. Hizayoroi +2 out of storage slip 23 -- already owned; best WS legs
    (STR+50 Atk+27 WSD+7 vs Anch. Hose +4 STR+42).
 2. Finish the TP Segomo's Mantle (Ambuscade): Acc/Atk+20, DEX+10, and
    PDT-10 (the last augment is still empty).
 3. Malignance Chapeau and Tabard -- the two missing Malignance pieces (Store TP, DT).
 4. Moonbow Belt (+1) -- MNK TP and WS waist.
 5. Sherida Earring, Schere Earring; Niqmaddu Ring, Gere Ring.
 6. Monk's Nodowa +1/+2 (JSE neck).
 7. Bhikku Empyrean +2/+3 -- Hose (TP), Cyclas (while Impetus is up), Gaiters (Footwork).
 8. Mpaca's set (Odyssey) -- TP and multi-hit / crit WSs.

============================================================
--]]

function get_sets()

    -- Ambuscade capes: same name, told apart by their augments (copied from the gear log)
    Capes = {}
    Capes.TP = { name="Segomo's Mantle", augments={'DEX+20','Accuracy+19 Attack+19','DEX+5','"Store TP"+10',}}
    Capes.WS = { name="Segomo's Mantle", augments={'STR+20','Accuracy+20 Attack+20','Accuracy+10','Weapon skill damage +10%','Occ. inc. resist. to stat. ailments+10',}}

    -- Weapon sets. 'None' never touches main/sub (default). gs c weapon cycles them.
    -- Hand-to-Hand uses both hands, so there is no sub.
    Weapon_modes = {'None', 'Karambit', 'DragonFangs'}
    Weapon_mode = 'None'
    sets.Weapons = {}
    sets.Weapons.Karambit    = {main="Karambit"}
    sets.Weapons.DragonFangs = {main="Dragon Fangs"}   -- in sack: move to a wardrobe first

    sets.Idle = {
        ammo="Oshasha's Treatise",
        head="Anchor. Crown +4",
        body="Anch. Cyclas +4",
        hands="Malignance Gloves",     -- DT-5
        legs="Malignance Tights",      -- DT-7
        feet="Malignance Boots",       -- DT-4
        neck="Elite Royal Collar",     -- DT-5
        waist="Plat. Mog. Belt",       -- DT-3 HP+10% MEva+15
        left_ear="Steelflash Earring",
        right_ear="Infused Earring",   -- Regen+1
        left_ring="Karieyh Ring +1",   -- Regain+5
        right_ring="Murky Ring",       -- DT-10
        back=Capes.TP,
    }

    -- Job Ability Sets
    sets.JA = {}
    sets.JA.Boost    = {hands="Anch. Gloves +4", waist="Ask Sash"}   -- Boost+9; Regain+200
    sets.JA.Focus    = {head="Anchor. Crown +4"}                     -- Focus+21
    sets.JA.Dodge    = {feet="Anch. Gaiters +4"}                     -- Dodge evasion+19
    sets.JA.Footwork = {feet="Anch. Gaiters +4"}                     -- Kick Attacks+10
    sets.JA.Chakra   = {                                             -- Chakra+66, then VIT
        head="Anchor. Crown +4", body="Anch. Cyclas +4", hands="Anch. Gloves +4",
        legs="Anch. Hose +4", feet="Anch. Gaiters +4",
    }

    -- Worn while the buff is up, over the engaged / idle set (not over DT)
    sets.Stance = {}
    sets.Stance.Boost    = {waist="Ask Sash"}            -- Regain+200 while Boost is active
    sets.Stance.Footwork = {feet="Anch. Gaiters +4"}     -- Kick Attacks+10 Kicks Attack+120

    -- Reive Mark neck (WSD+25%, first hit only): only on the WSs with few hits
    sets.Reive = {neck="Ygnas's Resolve +1"}
    Reive_WS = {['Howling Fist']=true, ['Dragon Kick']=true, ['Tornado Kick']=true}

    -- Treasure Hunter (gs c th): laid over the engaged set while on
    TH_on = false
    sets.TH = {
        ammo="Per. Lucky Egg",
    }

    -- Status Sets
    -- Doom set equips/locks automatically when Doomed. Manual toggle: gs c doom
    -- (no Doom gear owned yet; the party Cursna call still goes out)
    Doom_locked = false
    sets.Doom = {
    }

    -- Charm protection set. Toggle with: gs c charm  (no Charm gear owned yet)
    Charm_locked = false
    sets.Charm = {
    }

    -- Reduce Damage Taken set (DT-34)
    DT_locked = false        -- toggled by gs c DT; persists through aftercast
    HP_DT_threshold = 50     -- auto-equip DT when HP% drops to or below this value
    sets.DT = {
        ammo="Oshasha's Treatise",
        head="Anchor. Crown +4",
        body="Anch. Cyclas +4",        -- HP+138
        hands="Malignance Gloves",     -- DT-5
        legs="Malignance Tights",      -- DT-7
        feet="Malignance Boots",       -- DT-4
        neck="Elite Royal Collar",     -- DT-5
        waist="Plat. Mog. Belt",       -- DT-3 HP+10%
        left_ear="Steelflash Earring",
        right_ear="Infused Earring",
        left_ring="Chirich Ring +1",   -- Regen+2
        right_ring="Murky Ring",       -- DT-10
        back=Capes.TP,
    }

    -- Fast Casting set (none owned)
    sets.FC = {
    }

    -- TP building Sets
    sets.TP = {}
    TP_mode = 'Normal'

    -- Normal: Store TP+54, crits, DT-16 built in
    sets.TP.Normal = {
        ammo="Oshasha's Treatise",     -- Acc/Atk+5
        head="Anchor. Crown +4",       -- Crit+8 Haste+8
        body="Anch. Cyclas +4",        -- Crit damage+8 Haste+4
        hands="Malignance Gloves",     -- STP+12 PDL+4 DT-5 Haste+4
        legs="Malignance Tights",      -- STP+10 PDL+5 DT-7 Haste+9
        feet="Malignance Boots",       -- STP+9 PDL+2 DT-4 Haste+3
        neck="Rep. Plat. Medal",       -- STR+10 Atk+30
        waist="Cornelia's Belt",       -- STR+10 Counter+5
        left_ear="Steelflash Earring", -- STP+1 Acc+8
        right_ear="Tantra Earring",    -- Kick Attacks+1
        left_ring="Chirich Ring +1",   -- STP+6 Acc+10 Subtle Blow+10
        right_ring="Chirich Ring +1",  -- STP+6 Acc+10 Subtle Blow+10
        back=Capes.TP,                 -- STP+10 DEX+25 Kick Attacks+10
    }
    sets.TP.Defense = set_combine(sets.TP.Normal, {
        neck="Elite Royal Collar",     -- DT-5
        waist="Plat. Mog. Belt",       -- DT-3 HP+10%
        right_ring="Murky Ring",       -- DT-10 (total DT-34)
    })
    -- Acc: full Anchorite +4 (5-piece accuracy set bonus)
    sets.TP.Acc = set_combine(sets.TP.Normal, {
        ammo="Falcon Eye",             -- Acc+13 DEX+3
        hands="Anch. Gloves +4",       -- Acc+58
        legs="Anch. Hose +4",          -- Acc+59
        feet="Anch. Gaiters +4",       -- Acc+56 Kick Attacks+10
        right_ring="Ephramad's Ring",  -- Acc/Atk+20 STR/DEX+10
    })

    -- Weapon Skill Sets, first one is the default if not specified below
    -- (default = STR multi-hit: Howling, Raging, Tornado, Dragon Kick, Victory Smite, ...)
    sets.WS = {
        ammo="Oshasha's Treatise",     -- WSD+3
        head="Anchor. Crown +4",       -- STR+33 DEX+35 Crit+8
        body="Anch. Cyclas +4",        -- STR+39 DEX+40 Crit damage+8
        hands="Anch. Gloves +4",       -- WSD+12 STR+28 DEX+49
        legs="Anch. Hose +4",          -- STR+42 VIT+29
        feet="Anch. Gaiters +4",       -- STR+24 DEX+35, kicks
        neck="Fotia Gorget",           -- fTP on every hit
        waist="Fotia Belt",            -- fTP on every hit
        left_ear="Moonshade Earring",  -- TP Bonus +250
        right_ear="Flame Pearl",       -- STR+3
        left_ring="Ifrit Ring",        -- STR+8
        right_ring="Ephramad's Ring",  -- STR/DEX+10 Acc/Atk+20 PDL+10
        back=Capes.WS,                 -- STR+20 Atk+20 WSD+10%
    }

    sets.WS["Howling Fist"]  = set_combine(sets.WS, {})   -- fTP 2.05 / 3.55 / 5.75
    sets.WS["Raging Fists"]  = set_combine(sets.WS, {})   -- 5 hits, fTP 1.0 / 2.19 / 3.75
    sets.WS["Tornado Kick"]  = set_combine(sets.WS, {})   -- 3 hits, fTP 1.7 / 2.8 / 4.5
    sets.WS["Dragon Kick"]   = set_combine(sets.WS, {})   -- 2 hits, fTP 1.7 / 3.0 / 5.0
    sets.WS["Victory Smite"] = set_combine(sets.WS, {})   -- 4 hits, STR 80%, crit rate from TP

    -- Asuran Fists (8 hits, fTP 1.25, STR/VIT 15%): TP only changes accuracy
    sets.WS["Asuran Fists"]  = set_combine(sets.WS, {left_ear="Flame Pearl"})

    -- Shijin Spiral (5 hits, fTP 1.5, DEX up to 85%): TP only changes the plague chance
    sets.WS["Shijin Spiral"] = set_combine(sets.WS, {
        left_ear="Thunder Pearl",      -- DEX+3
        right_ear="Thunder Pearl",     -- DEX+3
        left_ring="Ramuh Ring",        -- DEX+8
        back=Capes.TP,                 -- DEX+25
    })

    -- At 2900+ TP Moonshade's TP Bonus runs past the 3000 cap: swap to STR.
    -- Laid over the WS set by equip_action_gear() (Shijin keeps its DEX ear).
    WS_full_TP = 2900
    sets.FullTP = {left_ear="Flame Pearl"}

end

-- Lays the Footwork feet and the Boost sash over a set while those buffs are up.
function with_stance(set)
    for buff, overlay in pairs(sets.Stance) do
        if buffactive[buff] then set = set_combine(set, overlay) end
    end
    return set
end

-- Returns the correct engaged set based on DT lock and current HP.
-- All aftercast/status_change paths call this so the logic lives in one place.
function get_current_set()
    if DT_locked or (player.hpp and player.hpp <= HP_DT_threshold) then
        return sets.DT
    end
    local set = with_stance(sets.TP[TP_mode])
    if TH_on then
        set = set_combine(set, sets.TH)
    end
    return set
end

-- Weapons for the current weapon mode ('None' = leave main/sub alone)
function equip_weapons()
    local w = sets.Weapons[Weapon_mode]
    if w then equip(w) end
end

-- Job ability and weapon skill gear. Called from precast, so it is on before the action
-- goes out, and again from midcast (nothing is sent twice if it is already worn).
function equip_action_gear(spell)
    if sets.JA[spell.english] then
        equip(sets.JA[spell.english])
    elseif spell.type == 'WeaponSkill' then
        equip(sets.WS[spell.english] or sets.WS)
        if player.tp and player.tp >= WS_full_TP and spell.english ~= 'Shijin Spiral' then
            equip(sets.FullTP)
        end
        if buffactive['Reive Mark'] and Reive_WS[spell.english] then equip(sets.Reive) end
    end
end

function precast(spell)
    equip_action_gear(spell)
    if buffactive['Doom'] then
        for slot,_ in pairs(sets.Doom) do enable(slot) end  -- Doom overrides a Charm lock
        equip(sets.Doom)
        send_command('@input /p Doomed, please Cursna.')
        for slot,_ in pairs(sets.Doom) do
            disable(slot)
        end
        return  -- Don't do anything else in precast while Doomed
    end
    if spell.cast_time then
        equip(sets.FC)
    end
end



function midcast(spell)
    equip_action_gear(spell)
end


function aftercast(spell)
    if player.status == 'Engaged' then
        equip(get_current_set())
    else
        equip(with_stance(sets.Idle))
    end
end

function status_change(new,old)
    if T{'Idle','Resting'}:contains(new) then
        equip(with_stance(sets.Idle))
    elseif new == 'Engaged' then
        equip(get_current_set())
    end
end


function self_command(command)
    command = command:upper()
    if command == 'DT' then
        -- Toggle manual DT lock. While locked, aftercast will always return sets.DT
        -- regardless of TP_mode. Toggle again (gs c DT) to release the lock.
        DT_locked = not DT_locked
        if DT_locked then
            windower.add_to_chat(8, 'GearSwap: DT LOCKED')
            equip(sets.DT)
        else
            windower.add_to_chat(8, 'GearSwap: DT UNLOCKED -- returning to ' .. TP_mode)
            equip(get_current_set())
        end
    elseif command == 'TP' then
        -- Cycle through Normal -> Defense -> Acc. Also clears any manual DT lock.
        DT_locked = false
        if TP_mode == 'Acc' then
            TP_mode = 'Normal'
        elseif TP_mode == 'Normal' then
            TP_mode = 'Defense'
        elseif TP_mode == 'Defense' then
            TP_mode = 'Acc'
        end
        windower.add_to_chat(8, 'TP mode: ' .. TP_mode)
        equip(get_current_set())
    elseif command == 'TH' then
        -- Treasure Hunter gear on/off in the engaged set
        TH_on = not TH_on
        windower.add_to_chat(8, 'GearSwap: Treasure Hunter ' .. (TH_on and 'ON' or 'OFF'))
        if player.status == 'Engaged' then equip(get_current_set()) end
    elseif command == 'WEAPON' then
        -- Cycle None -> Karambit -> DragonFangs. None leaves main/sub alone.
        local nxt = 1
        for i, m in ipairs(Weapon_modes) do
            if m == Weapon_mode then nxt = (i % #Weapon_modes) + 1 end
        end
        Weapon_mode = Weapon_modes[nxt]
        local w = sets.Weapons[Weapon_mode]
        windower.add_to_chat(8, 'GearSwap: weapons ' .. Weapon_mode ..
            (w and (' (' .. w.main .. ')') or ' (main/sub left alone)'))
        equip_weapons()
    elseif command == 'CHARM' then
        -- Toggle Charm protection lock. gs c charm again to release.
        Charm_locked = not Charm_locked
        if Charm_locked then
            equip(sets.Charm)
            for slot,_ in pairs(sets.Charm) do disable(slot) end
            windower.add_to_chat(8, 'GearSwap: CHARM LOCKED (gs c charm to unlock)')
        else
            for slot,_ in pairs(sets.Charm) do
                -- leave a slot locked if Doom is currently using it
                if not (buffactive['Doom'] and sets.Doom[slot]) then enable(slot) end
            end
            windower.add_to_chat(8, 'GearSwap: CHARM UNLOCKED')
            status_change(player.status)
        end
    elseif command == 'DOOM' then
        -- Toggle manual Doom-set lock. gs c doom again to release.
        Doom_locked = not Doom_locked
        if Doom_locked then
            for slot,_ in pairs(sets.Doom) do enable(slot) end  -- Doom overrides a Charm lock
            equip(sets.Doom)
            for slot,_ in pairs(sets.Doom) do disable(slot) end
            windower.add_to_chat(8, 'GearSwap: DOOM SET LOCKED (gs c doom to unlock)')
        else
            if buffactive['Doom'] then
                windower.add_to_chat(8, 'GearSwap: Still Doomed -- Doom set stays locked until cured')
            else
                for slot,_ in pairs(sets.Doom) do enable(slot) end
                windower.add_to_chat(8, 'GearSwap: DOOM SET UNLOCKED')
                status_change(player.status)
                if Charm_locked then
                    equip(sets.Charm)
                    for slot,_ in pairs(sets.Charm) do disable(slot) end
                end
            end
        end
    elseif command == 'UNLOCK' then
        -- Emergency release: unlock every slot (Charm, Doom, anything) and re-gear
        Charm_locked = false
        Doom_locked = false
        enable('main','sub','range','ammo','head','neck','left_ear','right_ear','body','hands',
               'left_ring','right_ring','back','waist','legs','feet')
        windower.add_to_chat(8, 'GearSwap: ALL SLOTS UNLOCKED')
        status_change(player.status)
    end
end


function buff_change(name, gain)
    -- Footwork / Boost gained or lost: put the matching feet / waist on or take them off.
    -- (A weapon skill in progress is left alone; its aftercast re-gears anyway.)
    if sets.Stance[name] and not midaction() then
        status_change(player.status)
    end
    -- Check if the buff gained/lost is Doom
    if name == 'Doom' then
        if gain then
            -- Equip the full Doom set and lock every slot it uses
            send_command('input /p Doomed! Equipping Doom set...')
            for slot,_ in pairs(sets.Doom) do enable(slot) end  -- Doom overrides a Charm lock
            equip(sets.Doom)
            for slot,_ in pairs(sets.Doom) do
                disable(slot)
            end
        elseif not Doom_locked then
            -- Re-enable every Doom-set slot now that Doom is cured
            -- (skipped if you locked the Doom set manually with gs c doom)
            for slot,_ in pairs(sets.Doom) do
                enable(slot)
            end
            send_command('input /p Doom removed!')
            -- Swap back to your current standing set
            status_change(player.status)
            -- Re-apply the Charm lock if it was on before Doom
            if Charm_locked then
                equip(sets.Charm)
                for slot,_ in pairs(sets.Charm) do disable(slot) end
            end
        end
    end
end


-- HP check is handled inside get_current_set(), which is called by aftercast and
-- status_change. With autoattack firing WSs and JAs constantly, aftercast triggers
-- frequently enough to catch HP threshold crossings without any packet hooks.
