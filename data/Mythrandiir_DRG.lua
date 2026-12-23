include('organizer-lib')

--[[
============================================================
MYTHRANDIIR_DRG GearSwap file v1.04
v1.00 First DRG file for Mythrandiir, built on Mythrandiir_SAM.lua v1.09 (same
      commands: gs c TP / DT / charm / doom / unlock / weapon / th). Sets from
      Myth's findAll export (GearSwap/data/export_findall/Mythrandiir.lua,
      2026-12-15). Every item name checked against res/items.lua and DRG-equippable.
        gs c weapon -- cycle: None (default, never touches main/sub) ->
                       Shining One -> Gae Buide (both with Tzacab Grip)
      TP: full Vishap +3/+4 artifact armor (5-piece accuracy set bonus, Store TP
      body, gear haste over the 25% cap with Ioskeha Belt), Pel. Earring +1
      (Physical damage limit+8%, Wyvern Lv+1), Chirich Ring +1 x2.
      WS: Impulse Drive and Stardiver (Fotia gorget + belt, Vishap Brais +3 WSD+10%,
      Moonshade + Pel. Earring +1). Stardiver (4 hits) trades Karieyh for STR.
      Jumps: the Vishap pieces carry the Jump bonuses (All Jumps TP Bonus body and
      hands, Jump Acc/Atk feet) and are already in the TP set; the JA sets name
      them anyway. Spirit Link -> Vishap Armet +3. Ancient Circle -> Vishap Brais +3.
      Call Wyvern: Wyvern HP / level gear (Vishap Brais +3, Updraft Mantle,
      Pel. Earring +1). Reive Mark at a WS -> Ygnas's Resolve +1.
      No DRG cape (Brigantia's Mantle) or DT armor owned yet: DT set is DT-15.
v1.01 Fickblix's Ring (2026-12-19): "Double Attack"+10, Subtle Blow+10 (its
      Pet: Acc / Damage+10% lines help the wyvern). TP Normal right ring, was
      the second Chirich Ring +1. Danzo Sune-Ate is SAM/NIN only -- not for DRG.
v1.02 Ephramad's Ring chosen instead of Fickblix's Ring (VR 11-2 pick:
      STR/DEX/AGI+10, Acc/Atk+20, Physical damage limit+10%) and Plat. Mog.
      Belt (VR 11-1: HP+10%, Magic Evasion+15, DT-3%).
        * Ephramad's Ring: WS right ring (was Ifrit Ring) for every WS built on
          sets.WS; Stardiver keeps Ifrit on the left.
        * TP Normal right ring back to Chirich Ring +1; Fickblix's Ring gone.
        * Plat. Mog. Belt: Idle, DT and TP Defense waist (was Ioskeha Belt).

v1.03 Earrings / rings kept on one side in every set (no item moves between slots):
        * Idle and DT: Anastasi -> left ear (left in TP.Defense / Call Wyvern), Infused -> right;
          Karieyh +1 / Chirich +1 -> left ring, Murky -> right (right in TP.Defense).
          Same gear, sides only.
      Rule (Mark, 2026-12-19): an earring / ring never moves between the left and right slot
      across sets (GearSwap can skip it as 'already worn' and leave a slot empty).

v1.04 Full check against Myth's findAll gear log saved 2026-12-22 (stats from BG Wiki).
        * Impulse Drive / Sonic Thrust: neck Rep. Plat. Medal (STR+10 Atk+30), was Fotia
          Gorget. Fotia only adds ~0.1 fTP, worth most on Stardiver / Penta Thrust, which
          keep it. If attack is capped (full party buffs) Fotia is about even or better.
        * New gear: Thrud Earring (STR+10 WSD+3). Left ear on Penta Thrust (TP only changes
          its accuracy), and on any WS at 2900+ TP, where Moonshade's TP Bonus is wasted.
        * New gear: Cornelia's Belt (STR+10 Haste+10). Impulse Drive waist at 2900+ TP only;
          below that Fotia Belt wins. Not for TP: gear haste is already over the cap.
        * Penta Thrust: left ring Ifrit (5 hits, WSD is first hit only).
        * TP Acc: Dragoon's Collar (Acc+15, was Portus Acc+3) and Ephramad's Ring (Acc+20
          DEX+10, was the second Chirich Acc+10).
        * Call Wyvern: Dragoon's Collar added (Wyvern Lv+1, on top of the earring's Lv+1).
        * WS / JA gear is now also put on in precast (was midcast only), so it is always on
          before the action packet goes out.
============================================================



============================================================
ALL GEAR (reference only — not equipped directly, for building
the Sets below). Update this list as gear is upgraded/replaced.
============================================================
main:       Shining One (DMG333, Impulse Drive +40%, WS crit rate from TP),
            Gae Buide (DMG329, no stats)
sub:        Tzacab Grip (Acc/Atk+10 HP+50)
ammo:       Oshasha's Treatise (Acc/Atk+5 WSD+3), Jukukik Feather (DEX+4 Acc+4)

head="Vishap Armet +3",        -- Acc+47 Atk+42 STR+37 Haste+7 Spirit Link+16
body="Vishap Mail +3",         -- STP+8 Acc+57 Atk+35 STR+41 All Jumps TP Bonus+39
hands="Vis. Fng. Gaunt. +3",   -- Acc+48 Atk+35 DEX+40 Haste+4 All Jumps TP Bonus+34
legs="Vishap Brais +3",        -- WSD+10 Acc+49 STR+43 Haste+5 Ancient Circle+1 Wyvern HP+27%
feet="Vishap Greaves +4",      -- Acc+56 Atk+35 STR+30 DEX+32 All Jumps Acc+30 Atk+26%

neck="Fotia Gorget",           -- WS latent (fTP / WS accuracy)
neck="Rep. Plat. Medal",       -- STR+10 Attack+30
neck="Ocachi Gorget",          -- STP+5
neck="Portus Collar",          -- DA+3 Acc+3
neck="Elite Royal Collar",     -- DT-5
neck="Ygnas's Resolve +1",     -- WSD+25% (Reives only)
neck="Dragoon's Collar",       -- Acc/Atk+15 Crit+2 Wyvern Lv+1

waist="Ioskeha Belt",          -- Haste+7 DA+8 Acc+12
waist="Fotia Belt",            -- WS latent
waist="Cornelia's Belt",       -- STR+10 Haste+10
waist="Plat. Mog. Belt",       -- DT-3 HP+10% MEva+15

xxx_ear="Pel. Earring +1" (right ear only: PDL+8% Subtle Blow+6 Wyvern Lv+1),
        "Thrud Earring" (STR+10 VIT+10 WSD+3), "Moonshade Earring" (TP Bonus +250), "Steelflash Earring" (Acc+8 STP+1),
        "Ethereal Earring" (Atk+5), "Anastasi Earring" (PDT-3 Regen+2 Wyvern HP+50),
        "Infused Earring" (Regen+1), "Peltast's Earring" (right ear, PDL+7%; +1 is better)

xxx_ring="Chirich Ring +1" x2 (STP+6 Acc+10), "Karieyh Ring +1" (WSD+4 Regain+5),
         "Ephramad's Ring" (STR/DEX/AGI+10 Acc/Atk+20 PDL+10), "Ifrit Ring" x2 (STR+8), "Murky Ring" (DT-10), "Ramuh Ring" (DEX+8),
         "Rajas Ring" (STP+5), "Drake Ring" (in safe: Jump latent)

back="Updraft Mantle",         -- Acc/Atk+20 VIT+8, Wyvern HP+100 Atk+20

============================================================
NEXT GEAR TO GET FOR DRG DAMAGE (easiest -> hardest)
============================================================
 1. Brigantia's Mantle x2 (Ambuscade) -- biggest single gain; no DRG cape today.
    TP: DEX+20 Acc/Atk+20 Acc+10 "Store TP"+10 (or DA+10) PDT-10
    WS: STR+20 Acc/Atk+20 STR+10 Weapon skill damage+10% PDT-10
 2. Dragoon's Collar -> Dgn. Collar +1/+2 (JSE neck, Odyssey) - TP and WS neck.
    The Dragoon's Collar you own is in TP Acc and Call Wyvern (v1.04).
 3. Sailfi Belt +1 (TP: Haste+9 TA+2) and Sherida Earring (DA+5 STR/DEX).
 4. Rings: Niqmaddu Ring (QA+3, TP and WS), Regal Ring, Epaminondas's Ring (WSD+5).
 5. [DONE v1.04] Thrud Earring (STR/WSD).
 6. Nyame set (Odyssey) - WS armor (Stardiver / Impulse Drive / Savage Blade) and DT.
 7. Gleti's set (Odyssey) - TP / multi-hit / crit WS armor.
 8. Peltast's +1 -> +2/+3 Empyrean armor (Plackart TP body, Vambraces WS hands,
    Mezail WS head, Schynbalds Spirit/Soul Jump feet) and Pteroslaver relic
    (Jump / Angon sets).
 9. Flam. Zucchetto +2 / Gambieras +2 (Flamma) for Camlann's / crit WS.
10. Weapon: Trishula (Aeonic) or Rhongomiant (Empyrean, Camlann's Torment). Shining
    One is already very good for Impulse Drive.

============================================================
--]]

function get_sets()

    -- Weapon sets. 'None' never touches main/sub (default): AutoAttack's weapon
    -- swaps and Magian trial weapons stay as you set them. gs c weapon cycles them.
    Weapon_modes = {'None', 'ShiningOne', 'GaeBuide'}
    Weapon_mode = 'None'
    sets.Weapons = {}
    sets.Weapons.ShiningOne = {main="Shining One", sub="Tzacab Grip"}
    sets.Weapons.GaeBuide   = {main="Gae Buide",   sub="Tzacab Grip"}

    sets.Idle = {
        ammo="Oshasha's Treatise",
        head="Vishap Armet +3",
        body="Vishap Mail +3",         -- Wyvern Regen+15
        hands="Vis. Fng. Gaunt. +3",
        legs="Vishap Brais +3",
        feet="Vishap Greaves +4",
        neck="Elite Royal Collar",     -- DT-5
        waist="Plat. Mog. Belt", -- DT-3% HP+10% MEva+15 (v1.02)
        left_ear="Anastasi Earring",   -- PDT-3 Regen+2
        right_ear="Infused Earring",   -- Regen+1
        left_ring="Karieyh Ring +1",   -- Regain+5
        right_ring="Murky Ring",       -- DT-10
        back="Updraft Mantle",
    }

    -- Job Ability Sets. The Jump pieces are all Vishap and already in the TP set;
    -- named here so it's clear which piece does what.
    sets.JA = {}
    sets.JA.Jump = {
        body="Vishap Mail +3",         -- All Jumps TP Bonus+39
        hands="Vis. Fng. Gaunt. +3",   -- All Jumps TP Bonus+34
        feet="Vishap Greaves +4",      -- All Jumps Acc+30 Atk+26%
    }
    sets.JA['High Jump']   = sets.JA.Jump
    sets.JA['Spirit Jump'] = sets.JA.Jump
    sets.JA['Soul Jump']   = sets.JA.Jump
    sets.JA['Spirit Link']    = {head="Vishap Armet +3"}   -- Spirit Link+16
    sets.JA['Ancient Circle'] = {legs="Vishap Brais +3"}   -- Ancient Circle+1
    -- Wyvern HP / level are set when it's called
    sets.JA['Call Wyvern'] = {
        legs="Vishap Brais +3",        -- Wyvern HP+27%
        back="Updraft Mantle",         -- Wyvern HP+100
        right_ear="Pel. Earring +1",   -- Wyvern Lv+1
        left_ear="Anastasi Earring",   -- Wyvern HP+50
        neck="Dragoon's Collar",       -- Wyvern Lv+1
    }

    -- Worn on the WS when the buff is up (overlays the WS set)
    sets.Buff = {}
    sets.Buff['Reive Mark'] = {neck="Ygnas's Resolve +1"}    -- WSD+25% inside Reives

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

    -- Reduce Damage Taken set(s). Only DT-15 / PDT-3 owned for DRG so far.
    DT_locked = false        -- toggled by gs c DT; persists through aftercast
    HP_DT_threshold = 50     -- auto-equip DT when HP% drops to or below this value
    sets.DT = {
        ammo="Oshasha's Treatise",
        head="Vishap Armet +3",
        body="Vishap Mail +3",
        hands="Vis. Fng. Gaunt. +3",
        legs="Vishap Brais +3",
        feet="Vishap Greaves +4",
        neck="Elite Royal Collar",     -- DT-5
        waist="Plat. Mog. Belt", -- DT-3% HP+10% MEva+15 (v1.02)
        left_ear="Anastasi Earring",   -- PDT-3
        right_ear="Infused Earring",
        left_ring="Chirich Ring +1",   -- Regen+2
        right_ring="Murky Ring",       -- DT-10
        back="Updraft Mantle",
    }

    -- Fast Casting set (none owned)
    sets.FC = {
    }

    -- TP building Sets
    sets.TP = {}
    TP_mode = 'Normal'

    -- Normal: full Vishap (accuracy set bonus) + Store TP (STP+26) + PDL ear
    sets.TP.Normal = {
        ammo="Oshasha's Treatise",     -- Acc/Atk+5
        head="Vishap Armet +3",        -- Acc+47 Atk+42 Haste+7
        body="Vishap Mail +3",         -- STP+8
        hands="Vis. Fng. Gaunt. +3",   -- Haste+4
        legs="Vishap Brais +3",        -- Haste+5
        feet="Vishap Greaves +4",      -- Acc+56 Atk+35
        neck="Ocachi Gorget",          -- STP+5
        waist="Ioskeha Belt",          -- DA+8 Haste+7
        left_ear="Steelflash Earring", -- STP+1 Acc+8
        right_ear="Pel. Earring +1",   -- PDL+8% Wyvern Lv+1
        left_ring="Chirich Ring +1",   -- STP+6 Acc+10
        right_ring="Chirich Ring +1", -- STP+6 Acc+10 (v1.02; Fickblix's Ring not taken)
        back="Updraft Mantle",         -- Acc/Atk+20
    }
    sets.TP.Defense = set_combine(sets.TP.Normal, {
        neck="Elite Royal Collar",     -- DT-5
        left_ear="Anastasi Earring",   -- PDT-3
        waist="Plat. Mog. Belt",       -- DT-3% HP+10% (v1.02)
        right_ring="Murky Ring",       -- DT-10 (total DT-18 PDT-3)
    })
    sets.TP.Acc = set_combine(sets.TP.Normal, {
        neck="Dragoon's Collar",       -- Acc/Atk+15 Crit+2 (v1.04)
        left_ear="Steelflash Earring", -- Acc+8
        right_ring="Ephramad's Ring",  -- Acc/Atk+20 STR/DEX+10 (v1.04)
    })

    -- Weapon Skill Sets, first one is the default if not specified below
    -- (default = STR physical: Impulse Drive, Sonic Thrust, Penta Thrust, ...)
    sets.WS = {
        ammo="Oshasha's Treatise",     -- WSD+3
        head="Vishap Armet +3",        -- STR+37 Atk+42
        body="Vishap Mail +3",         -- STR+41 Atk+35
        hands="Vis. Fng. Gaunt. +3",
        legs="Vishap Brais +3",        -- WSD+10 STR+43
        feet="Vishap Greaves +4",      -- STR+30 Atk+35
        neck="Fotia Gorget",
        waist="Fotia Belt",
        left_ear="Moonshade Earring",  -- TP Bonus +250
        right_ear="Pel. Earring +1",   -- PDL+8%
        left_ring="Karieyh Ring +1",   -- WSD+4 WS Acc+10
        right_ring="Ephramad's Ring", -- STR/DEX/AGI+10 Acc/Atk+20 PDL+10% (v1.02)
        back="Updraft Mantle",         -- Acc/Atk+20
    }

    -- Impulse Drive (2 hits, STR 100%; Shining One adds +40% and TP-based crit rate)
    -- fTP 1.0 / 3.0 / 5.5: Moonshade is huge here; STR/Attack neck over Fotia (v1.04)
    sets.WS["Impulse Drive"] = set_combine(sets.WS, {neck="Rep. Plat. Medal"})

    -- Stardiver (4 hits, STR 85%): WSD only on the first hit, so STR over Karieyh
    sets.WS["Stardiver"] = set_combine(sets.WS, {left_ring="Ifrit Ring"})

    -- Sonic Thrust: high fTP (3.0+), so the STR/Attack neck beats Fotia
    sets.WS["Sonic Thrust"] = set_combine(sets.WS, {neck="Rep. Plat. Medal"})
    -- Penta Thrust (5 hits): TP only changes accuracy -> Thrud over Moonshade
    sets.WS["Penta Thrust"] = set_combine(sets.WS, {left_ear="Thrud Earring", left_ring="Ifrit Ring"})

    -- At 2900+ TP Moonshade's TP Bonus runs past the 3000 cap: swap to STR (v1.04).
    -- Laid over the WS set by equip_action_gear().
    WS_full_TP = 2900
    sets.FullTP = {left_ear="Thrud Earring"}                                 -- any WS
    sets.FullTP_ID = {left_ear="Thrud Earring", waist="Cornelia's Belt"}     -- Impulse Drive

end

-- Returns the correct engaged set based on DT lock and current HP.
-- All aftercast/status_change paths call this so the logic lives in one place.
function get_current_set()
    if DT_locked or (player.hpp and player.hpp <= HP_DT_threshold) then
        return sets.DT
    end
    if TH_on then
        return set_combine(sets.TP[TP_mode], sets.TH)
    end
    return sets.TP[TP_mode]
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
        if player.tp and player.tp >= WS_full_TP then
            equip(spell.english == 'Impulse Drive' and sets.FullTP_ID or sets.FullTP)
        end
        for buff, overlay in pairs(sets.Buff) do
            if buffactive[buff] then equip(overlay) end
        end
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
        equip(sets.Idle)
    end
end

function status_change(new,old)
    if T{'Idle','Resting'}:contains(new) then
        equip(sets.Idle)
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
        -- Cycle None -> ShiningOne -> GaeBuide. None leaves main/sub alone.
        local nxt = 1
        for i, m in ipairs(Weapon_modes) do
            if m == Weapon_mode then nxt = (i % #Weapon_modes) + 1 end
        end
        Weapon_mode = Weapon_modes[nxt]
        local w = sets.Weapons[Weapon_mode]
        windower.add_to_chat(8, 'GearSwap: weapons ' .. Weapon_mode ..
            (w and (' (' .. w.main .. ' / ' .. w.sub .. ')') or ' (main/sub left alone)'))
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
