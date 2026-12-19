include('organizer-lib')

--[[
============================================================
SCRACHEEBRAT_RDM GearSwap file v1.01
v1.00 First RDM file for Scracheebrat, same layout and commands as Myth's / Shadow's
      files (gs c TP / DT / charm / doom / unlock / weapon / th). Sets from
      Scracheebrat's findAll data (2026-12-19). Every item name checked against
      res/items.lua and RDM-equippable.
        gs c weapon -- cycle: None (default, never touches main/sub) ->
                       Naegling (Savage Blade) -> Magic (Bolelabunga, Refresh+1)
                       Both use Diamond Aspis (Acc/M.Acc+40, MAB+30).
      Spells: precast = Fast Cast. Midcast picks a set by spell:
        Enfeebling (MND or INT spells), Enhancing (duration: Haste, Refresh, Flurry,
        Protect/Shell, Regen...; skill: Phalanx, Temper, Gain, En-spells, Bar-spells,
        Stoneskin), Cure, Elemental / Divine nukes, Dark (Drain / Aspir / Bio).
      Medada's Ring (Voracious Resurgence pick: INT+10 M.Acc+20 MAB+10 Fast Cast+10%)
      is built in: Fast Cast, Enfeebling and nuke sets. Until Scrachee has it,
      GearSwap simply skips that ring slot.
      Idle legs: Carmine Cuisses +1 (Movement speed +18%).
      Sucellos's Cape: findAll doesn't record augments. If Scrachee has more than
      one, replace back="Sucellos's Cape" with the full line from //gs export.
v1.01 Fix: the left ear came out empty after a Cure (seen in Scrachee's //gs export,
      2026-12-19). The Cure set moved the Lifestorm Earring to the right ear; going
      back to Idle (Lifestorm left, Hermetic right), GearSwap saw Lifestorm already
      worn and skipped it, then Hermetic took the right ear -> left ear empty.
      Every earring and ring now stays on one side in every set:
        left ear: Lifestorm, Strophadic, Snow Pearl, Steelflash | right ear: Hermetic, Moonshade
        left ring: Medada's, Murky, K'ayres | right ring: Sangoma, Adoulin, Beeline
      (Enfeebling / Cure / Savage Blade / magical WS ears and the TP Defense and
      Savage Blade rings moved sides; same gear otherwise.)
      Sucellos's Cape named with its augments from //gs export (INT+20,
      M.Acc / M.Dmg+20) as Capes.Sucellos.

============================================================



============================================================
ALL GEAR (reference only — not equipped directly, for building
the Sets below). Update this list as gear is upgraded/replaced.
============================================================
main:       Naegling (Savage Blade +15%), Bolelabunga (club, MAB+16 Refresh+1 Regen+1),
            Caliburnus (DMG156, no stats)
sub:        Diamond Aspis (Acc/M.Acc+40 MAB+30), Evalach (MAB+10 DT-3),
            Matamata Shield +1 (PDT-9)
ammo:       Oshasha's Treatise (Acc/Atk+5 WSD+3), Psilomene (MP+45 Enmity-3)

head="Atro. Chapeau +4",       -- Fast Cast+16% M.Acc+64 MB dmg+10 Haste+6
head="Jhakri Coronal",         -- MAB+26 M.Acc+26 INT+28
head="Umuthi Hat",             -- Enhancing skill+13, Stoneskin cast time-15%, En-spell dmg+8

body="Atrophy Tabard +3",      -- Refresh+3, Refresh potency+2, Enfeebling skill+21, M.Acc+55
body="Jhakri Robe +1",         -- MAB+40 M.Acc+40 INT+47 Acc/Atk+40 Refresh+3

hands="Atro. Gloves +4",       -- Enhancing duration+20% WSD+9 M.Acc+63 MND+48
hands="Psycloth Manillas",     -- MAB+17 M.Acc+17 Elemental skill+20 (x2 owned)
hands="Umuthi Gloves",         -- PDT-4

legs="Atrophy Tights +3",      -- Enhancing skill+21 Cure potency+12% INT+44 MND+39
legs="Jhakri Slops",           -- MAB+27 M.Acc+27 INT+44 STP+5
legs="Carmine Cuisses +1",     -- Movement speed+18% Haste+6 Acc/Atk+35 Enhancing skill+18

feet="Atro. Boots +4",         -- M.Acc+66 MND+34 M.Eva+152
feet="Jhakri Pigaches",        -- MAB+24 M.Acc+24
feet="Umbani Boots",           -- MAB+20 Conserve MP+5

neck="Weike Torque",           -- Enfeebling skill+7 M.Acc+2
neck="Sibyl Scarf",            -- MAB+10 INT+10
neck="Rep. Plat. Medal",       -- STR+10 Attack+30
neck="Defiant Collar",         -- Acc+8 TA+1
neck="Elite Royal Collar",     -- DT-5

waist="Cornelia's Belt",       -- Haste+10 STR+10
waist="Plat. Mog. Belt",       -- DT-3 HP+10%
waist="Cognition Belt",        -- INT+7
waist="Famine Sash",           -- M.Acc+4 Acc/Atk+10

xxx_ear="Moonshade Earring", "Hermetic Earring" (M.Acc+7 MAB+3), "Strophadic Earring"
        (INT+3 MAB+4), "Lifestorm Earring" (MND+4), "Steelflash Earring" (Acc+8 STP+1),
        "Snow Pearl" (INT+3)

xxx_ring="Medada's Ring" (not owned yet: INT+10 M.Acc+20 MAB+10 FC+10%),
         "Murky Ring" (DT-10), "Adoulin Ring" (MAB+7 M.Acc+5 Atk+15), "Sangoma Ring"
         (M.Acc+8 MP+70), "Shiva Ring" (INT+8), "K'ayres Ring" (STP+5), "Jhakri Ring"

back="Sucellos's Cape",        -- INT+20 M.Acc+20 M.Dmg+20, Enfeebling effect+10 Enhancing duration+20%
back="Kumbira Cape",           -- M.Acc+7 Regen+1
back="Nifty Mantle",           -- DEX+5 Atk+9

============================================================
NEXT GEAR TO GET (easiest -> hardest)
============================================================
 1. Medada's Ring (Voracious Resurgence) - already built into the sets.
 2. Sucellos's Cape x2 augmented (Ambuscade): magic (INT/MND, M.Acc/M.Dmg+20,
    MAB+10 / Enfeebling) and melee (STR/DEX, Acc/Atk+20, WSD+10%).
 3. Duelist's Torque +1/+2 (JSE neck), Kishar Ring (Fast Cast / enfeeble duration),
    Regal Earring (MND / enfeebling), Malignance Earring.
 4. Lethargy +2/+3 Empyrean (Chain duration / enhancing on others, enfeebling) and
    Vitiation relic (enhancing duration body/legs, enfeebling).
 5. Nyame / Malignance pieces for DT, Savage Blade and melee.
 6. Crocea Mors or Daybreak / Maxentius for nuking / enspell weapons.

============================================================
--]]

function get_sets()

    -- Sucellos's Cape with its augments (from //gs export, 2026-12-19)
    Capes = {}
    Capes.Sucellos = { name="Sucellos's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20',}}

    -- Weapon sets. 'None' never touches main/sub (default). gs c weapon cycles them.
    Weapon_modes = {'None', 'Naegling', 'Magic'}
    Weapon_mode = 'None'
    sets.Weapons = {}
    sets.Weapons.Naegling = {main="Naegling",    sub="Diamond Aspis"}
    sets.Weapons.Magic    = {main="Bolelabunga", sub="Diamond Aspis"}

    -- Idle: Refresh, damage taken, movement speed
    sets.Idle = {
        ammo="Psilomene",              -- MP+45
        head="Atro. Chapeau +4",
        body="Atrophy Tabard +3",      -- Refresh+3
        hands="Umuthi Gloves",         -- PDT-4
        legs="Carmine Cuisses +1",     -- Movement speed+18%
        feet="Atro. Boots +4",         -- M.Eva+152
        neck="Elite Royal Collar",     -- DT-5
        waist="Plat. Mog. Belt",       -- DT-3
        left_ear="Lifestorm Earring",
        right_ear="Hermetic Earring",
        left_ring="Murky Ring",        -- DT-10
        right_ring="Sangoma Ring",     -- MP+70
        back="Kumbira Cape",           -- Regen+1
    }

    -- Job Ability Sets
    sets.JA = {}

    -- Worn on the WS when the buff is up (overlays the WS set)
    sets.Buff = {}

    -- Treasure Hunter (gs c th): no TH gear owned for RDM yet
    TH_on = false
    sets.TH = {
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

    -- Reduce Damage Taken set(s)
    DT_locked = false        -- toggled by gs c DT; persists through aftercast
    HP_DT_threshold = 50     -- auto-equip DT when HP% drops to or below this value
    sets.DT = set_combine(sets.Idle, {
        legs="Atrophy Tights +3",      -- no DT legs owned; Carmine stays for Idle only
    })

    ------------------------------------------------------------------
    -- Spells
    ------------------------------------------------------------------
    -- Precast: Fast Cast (RDM trait Fast Cast V 30% + gear)
    sets.FC = {
        head="Atro. Chapeau +4",       -- Fast Cast+16%
        left_ring="Medada's Ring",     -- Fast Cast+10%
    }
    sets.FC.Stoneskin = set_combine(sets.FC, {
        head="Umuthi Hat",             -- Stoneskin casting time-15%
    })

    sets.Midcast = {}

    -- Enfeebling: magic accuracy first (full Atrophy = 5-piece M.Acc set bonus)
    sets.Midcast.Enfeebling = {
        ammo="Psilomene",
        head="Atro. Chapeau +4",       -- M.Acc+64
        body="Atrophy Tabard +3",      -- Enfeebling skill+21 M.Acc+55
        hands="Atro. Gloves +4",       -- M.Acc+63 MND+48
        legs="Atrophy Tights +3",      -- INT+44 MND+39
        feet="Atro. Boots +4",         -- M.Acc+66
        neck="Weike Torque",           -- Enfeebling skill+7
        waist="Famine Sash",           -- M.Acc+4
        left_ear="Lifestorm Earring",  -- MND+4
        right_ear="Hermetic Earring",  -- M.Acc+7
        left_ring="Medada's Ring",     -- M.Acc+20 INT+10
        right_ring="Sangoma Ring",     -- M.Acc+8
        back=Capes.Sucellos,           -- Enfeebling effect+10 M.Acc+20 INT+20
    }
    -- MND-based (Slow, Paralyze, Silence, Addle, Distract, Frazzle, Dia) use the above.
    -- INT-based: swap the MND ear for INT.
    sets.Midcast.EnfeeblingINT = set_combine(sets.Midcast.Enfeebling, {
        left_ear="Snow Pearl",         -- INT+3
    })

    -- Enhancing, duration-based (Haste, Refresh, Flurry, Protect, Shell, Regen,
    -- Aquaveil, Blink, Sneak, Invisible, Klimaform...): +40% duration
    sets.Midcast.EnhancingDuration = {
        head="Atro. Chapeau +4",
        body="Atrophy Tabard +3",
        hands="Atro. Gloves +4",       -- Enhancing duration+20%
        legs="Atrophy Tights +3",      -- Enhancing skill+21
        feet="Atro. Boots +4",
        back=Capes.Sucellos,           -- Enhancing duration+20%
    }
    sets.Midcast.Refresh = set_combine(sets.Midcast.EnhancingDuration, {
        body="Atrophy Tabard +3",      -- Refresh potency+2
    })
    -- Enhancing, skill-based (Phalanx, Temper, Gain-*, En-spells, Bar-spells, Stoneskin)
    sets.Midcast.EnhancingSkill = set_combine(sets.Midcast.EnhancingDuration, {
        head="Umuthi Hat",             -- Enhancing skill+13, En-spell dmg+8
        legs="Atrophy Tights +3",      -- Enhancing skill+21
    })

    -- Cure: Cure potency + MND
    sets.Midcast.Cure = {
        head="Atro. Chapeau +4",       -- MND+42
        body="Atrophy Tabard +3",      -- MND+43
        hands="Atro. Gloves +4",       -- MND+48
        legs="Atrophy Tights +3",      -- Cure potency+12%
        feet="Atro. Boots +4",         -- MND+34
        left_ear="Lifestorm Earring",  -- MND+4
    }

    -- Elemental / Divine nukes: MAB, M.Acc, INT
    sets.Midcast.Nuke = {
        ammo="Psilomene",
        head="Jhakri Coronal",         -- MAB+26
        body="Jhakri Robe +1",         -- MAB+40
        hands="Psycloth Manillas",     -- MAB+17 Elemental skill+20
        legs="Jhakri Slops",           -- MAB+27
        feet="Jhakri Pigaches",        -- MAB+24
        neck="Sibyl Scarf",            -- MAB+10 INT+10
        waist="Cognition Belt",        -- INT+7
        left_ear="Strophadic Earring", -- MAB+4 INT+3
        right_ear="Hermetic Earring",  -- MAB+3 M.Acc+7
        left_ring="Medada's Ring",     -- MAB+10 M.Acc+20 INT+10
        right_ring="Adoulin Ring",     -- MAB+7 M.Acc+5
        back=Capes.Sucellos,           -- INT+20 M.Acc+20 M.Dmg+20
    }

    -- Dark magic (Drain, Aspir, Bio...): magic accuracy
    sets.Midcast.Dark = set_combine(sets.Midcast.EnfeeblingINT, {
        neck="Sibyl Scarf",
    })

    ------------------------------------------------------------------
    -- TP building Sets (Naegling + Diamond Aspis)
    ------------------------------------------------------------------
    sets.TP = {}
    TP_mode = 'Normal'

    sets.TP.Normal = {
        ammo="Oshasha's Treatise",     -- Acc/Atk+5
        head="Atro. Chapeau +4",       -- Acc+64 Haste+6
        body="Jhakri Robe +1",         -- Acc/Atk+40 Refresh+3
        hands="Atro. Gloves +4",       -- Acc+63 Atk+35
        legs="Carmine Cuisses +1",     -- Acc/Atk+35 Haste+6
        feet="Atro. Boots +4",         -- Acc+66
        neck="Defiant Collar",         -- Acc+8 TA+1
        waist="Cornelia's Belt",       -- Haste+10 STR+10
        left_ear="Steelflash Earring", -- Acc+8 STP+1
        right_ear="Moonshade Earring",
        left_ring="K'ayres Ring",      -- STP+5 Atk+5
        right_ring="Adoulin Ring",     -- Acc+5 Atk+15
        back="Nifty Mantle",           -- DEX+5 Atk+9
    }
    sets.TP.Defense = set_combine(sets.TP.Normal, {
        neck="Elite Royal Collar",     -- DT-5
        waist="Plat. Mog. Belt",       -- DT-3
        hands="Umuthi Gloves",         -- PDT-4
        left_ring="Murky Ring",        -- DT-10
    })
    sets.TP.Acc = set_combine(sets.TP.Normal, {
        legs="Atrophy Tights +3",      -- 5-piece Atrophy accuracy set bonus
        right_ring="Beeline Ring",     -- Acc+6
    })

    ------------------------------------------------------------------
    -- Weapon Skill Sets, first one is the default if not specified below
    ------------------------------------------------------------------
    -- Savage Blade (Naegling): STR 50% / MND 50%, WSD
    sets.WS = {
        ammo="Oshasha's Treatise",     -- WSD+3
        head="Atro. Chapeau +4",       -- STR+29 MND+42 Acc+64
        body="Jhakri Robe +1",         -- STR+34 MND+32 Atk+40
        hands="Atro. Gloves +4",       -- WSD+9 MND+48
        legs="Jhakri Slops",           -- STR+39 MND+26 Atk+27
        feet="Atro. Boots +4",         -- STR+20 MND+34
        neck="Rep. Plat. Medal",       -- STR+10 Atk+30
        waist="Cornelia's Belt",       -- STR+10
        left_ear="Lifestorm Earring",  -- MND+4
        right_ear="Moonshade Earring", -- TP Bonus+250
        left_ring="K'ayres Ring",      -- Atk+5
        right_ring="Adoulin Ring",     -- Atk+15
        back="Nifty Mantle",           -- Atk+9
    }
    sets.WS["Savage Blade"] = set_combine(sets.WS, {})
    sets.WS["Black Halo"]   = set_combine(sets.WS, {})

    -- Magical WSs: the nuke set + Moonshade
    sets.WS.Magic = set_combine(sets.Midcast.Nuke, {
        right_ear="Moonshade Earring",
    })
    sets.WS["Sanguine Blade"] = sets.WS.Magic
    sets.WS["Seraph Blade"]   = sets.WS.Magic
    sets.WS["Red Lotus Blade"] = sets.WS.Magic
    sets.WS["Burning Blade"]  = sets.WS.Magic

end

-- Spell -> midcast set
local MND_ENFEEBLES = S{'Slow','Slow II','Paralyze','Paralyze II','Silence','Addle','Addle II',
    'Distract','Distract II','Distract III','Frazzle','Frazzle II','Frazzle III','Dia','Dia II','Dia III',
    'Diaga'}
local SKILL_ENHANCING = S{'Phalanx','Phalanx II','Temper','Temper II','Stoneskin'}

function magic_set(spell)
    local skill = spell.skill
    if skill == 'Enfeebling Magic' then
        if MND_ENFEEBLES:contains(spell.english) then return sets.Midcast.Enfeebling end
        return sets.Midcast.EnfeeblingINT
    elseif skill == 'Enhancing Magic' then
        local n = spell.english
        if n:startswith('Refresh') then return sets.Midcast.Refresh end
        if SKILL_ENHANCING:contains(n) or n:startswith('Gain-') or n:startswith('En')
           or n:startswith('Bar') then
            return sets.Midcast.EnhancingSkill
        end
        return sets.Midcast.EnhancingDuration
    elseif skill == 'Healing Magic' then
        if spell.english:startswith('Cure') or spell.english:startswith('Cura') then
            return sets.Midcast.Cure
        end
    elseif skill == 'Elemental Magic' or skill == 'Divine Magic' then
        return sets.Midcast.Nuke
    elseif skill == 'Dark Magic' then
        return sets.Midcast.Dark
    end
    return nil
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

function precast(spell)
    if buffactive['Doom'] then
        for slot,_ in pairs(sets.Doom) do enable(slot) end  -- Doom overrides a Charm lock
        equip(sets.Doom)
        send_command('@input /p Doomed, please Cursna.')
        for slot,_ in pairs(sets.Doom) do
            disable(slot)
        end
        return  -- Don't do anything else in precast while Doomed
    end
    if spell.action_type == 'Magic' then
        equip(sets.FC[spell.english] or sets.FC)
    end
end



function midcast(spell)
    if sets.JA[spell.english] then
        equip(sets.JA[spell.english])
    elseif spell.type == 'WeaponSkill' then
        local ws_set = sets.WS[spell.english] or sets.WS
        equip(ws_set)
        for buff, overlay in pairs(sets.Buff) do
            if buffactive[buff] then equip(overlay) end
        end
    elseif spell.action_type == 'Magic' then
        local set = magic_set(spell)
        if set then equip(set) end
    end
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
        -- Cycle None -> Naegling -> Magic. None leaves main/sub alone.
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
