include('organizer-lib')

--[[
============================================================
SHADOWHAMMER_WAR GearSwap file v1.13
v1.01 Reorganized the created Version section and ALL GEAR section to the top.
v1.02 Added 3 pieces of Revelation gear (head, body, hands)
v1.03 Added the rest of DOOM set, and DOOM status lockouts
v1.04 Added sets.Charm (Unyielding Ring, right_ring) with lock toggle: gs c charm
      (lock/unlock). Added gs c unlock to release every locked slot. Doom now
      takes priority over a Charm lock and the Charm lock re-applies after Doom.
v1.05 Added gs c doom manual Doom-set lock toggle (auto Doom on buff still works).
      gs c unlock now also clears the manual Doom lock.
v1.06 Added Lamia Garland (head) to sets.Charm.
v1.07 Added Boii gear (Mask +2, Lorica +2, Mufflers +1, Cuisses +1) to ALL GEAR.
      Boii Mask +2 -> TP.Normal/Defense, DT, Idle. Boii Lorica +2 -> TP.Defense, DT, Idle,
      and new sets.JA['Blood Rage']. New sets.JA.Restraint (Boii Mufflers +1).
      Boii Calligae +1 lines are commented out (TP.Normal, JA.Retaliation) until obtained.
v1.08 Got Boii Mufflers +2, Cuisses +2, Calligae +1 (replace the +1 Mufflers/Cuisses).
      Mufflers +2 (WSD+8%) -> Upheaval/Fell Cleave/Steel Cyclone and JA.Restraint.
      Cuisses +2 (Haste+8, DA+7, Phys dmg limit+7%) -> TP.Normal, Upheaval, Fell Cleave,
      King's Justice. Calligae +1 -> JA.Retaliation. TP.Normal feet stay Flam. Gambieras +2
      (Boii Calligae +1 would push gear Haste past the 25% cap).
v1.09 Got Boii Calligae +2 (last Empyrean +2 piece; replaces Calligae +1). Calligae +2 ->
      JA.Retaliation (Retaliation+28), DT and TP.Defense feet (DT-9% vs Revelation Sab. -5%).
      TP.Normal feet stay Flam. Gambieras +2 (DA+6/STP+6, Haste cap); Idle keeps Hermes' Sandals.
v1.10 Fickblix's Ring (2026-12-19): "Double Attack"+10, Subtle Blow+10 (pet
      lines don't count). Right ring, was Moonbeam: TP.Normal and the WS sets
      default, Upheaval, Fell Cleave, Steel Cyclone, Ukko's Fury, King's
      Justice. Kept: TP.Defense / TP.Acc (Moonbeam DT-4), Full Break (landing
      the effect needs accuracy).
v1.11 Ephramad's Ring chosen instead of Fickblix's Ring (VR 11-2 pick:
      STR/DEX/AGI+10, Acc/Atk+20, Physical damage limit+10%) and Plat. Mog.
      Belt (VR 11-1: HP+10%, Magic Evasion+15, DT-3%).
        * Ephramad's Ring (right ring) wherever v1.10 had Fickblix's (TP.Normal,
          WS default, Upheaval, Fell Cleave, Steel Cyclone, Ukko's Fury, King's
          Justice); also TP.Acc and Full Break (was Moonbeam; Acc+20).
        * Plat. Mog. Belt: Idle and DT (was Audumbla Sash, PDT-4%: DT-3% also
          covers magic, plus HP+10%) and TP.Defense (was Sailfi Belt +1).

v1.12 Earrings / rings kept on one side in every set (no item moves between slots):
        * Idle and DT right ear: Boii Earring +1 (was Cessance). Cessance is left in TP.Normal /
          TP.Acc, and Alabaster holds the left ear in Idle / DT, so Cessance had to go there.
          Neither earring has DT; Boii +1 is already the right ear in the TP / WS sets.
      Rule (Mark, 2026-12-19): an earring / ring never moves between the left and right slot
      across sets (GearSwap can skip it as 'already worn' and leave a slot empty).
v1.13 Gear review (2026-12-21 //find gear log). Every item the sets use is in inventory /
      wardrobes. New: Warrior's Charge JA set = Agoge Cuisses +4 (its augment: Enhances
      "Warrior's Charge" effect; it was owned but no set used it). No other set changed.
        * Gavialis Helm is no longer owned; nothing triggers sets.WS.Gavialis (no WS set
          has a Gavialis day list), so it stays inert.
============================================================


	   
============================================================
ALL GEAR (reference only — not equipped directly, for building
the Sets below). Update this list as gear is upgraded/replaced.
============================================================
main:       Ragnarok, Ukonvasara, Lycurgos
sub:        Duplus Grip
range:      Snakeeye +1
ammo:       Aurgelmir orb, Iron Gobbet, Impatiens, Thr. Tomahawk, Seeth. Bomblet +1, Yetshila

head="Pumm. Mask +4",
head="Agoge Mask +4",
head="Flam. Zucchetto +2",
head={ name="Valorous Mask", augments={'STR+6','Pet: Accuracy+17 Pet: Rng. Acc.+17',}},
head="Revelation Masque",
head="Lamia Garland",
head="Boii Mask +2",

body="Pumm. Lorica +4",
body="Agoge Lorica +4",
body={ name="Valorous Mail", augments={'DEX+7','Phys. dmg. taken -2%','Weapon skill damage +5%','Mag. Acc.+14 "Mag.Atk.Bns."+14',}},
body={ name="Odyss. Chestplate", augments={'Accuracy+3 Attack+3','"Fast Cast"+2','Magic burst dmg.+9%',}},
body="Revelation Plate.",
body="Boii Lorica +2",

hands="Pumm. Mufflers +4",
hands="Agoge Mufflers +4",
hands="Flam. Manopolas +2",
hands="Sulev. Gauntlets +2",
hands="Revelation Gaunt.",
hands="Boii Mufflers +2",

legs="Pumm. Cuisses +4",
legs="Agoge Cuisses +4",
legs="Flamma Dirs +2",
legs={ name="Odyssean Cuisses", augments={'MND+12','Attack+19','Weapon skill damage +7%',}},
legs={ name="Odyssean Cuisses", augments={'"Occult Acumen"+5','STR+3','Weapon skill damage +9%',}},
legs={ name="Odyssean Cuisses", augments={'Enmity+5','Damage taken-2%','Mag. Acc.+9 "Mag.Atk.Bns."+9',}},
legs="Revelation Brais",
legs="Boii Cuisses +2",

feet="Pumm. Calligae +4",
feet="Agoge Calligae +4",
feet="Flam. Gambieras +2",
feet="Sulev. Leggings +2",
feet="Hermes' Sandals",
feet="Revelation Sab.",
feet="Boii Calligae +2",

neck={ name="War. Beads +2", augments={'Path: A',}},
neck="Fotia Gorget",
neck="Apathy gorget",

waist="Sailfi Belt +1",
waist="Fotia Belt",
waist="Audumbla Sash",

xxx_ear="Brutal Earring",
xxx_ear="Cessance Earring",
xxx_ear="Thrud Earring",
xxx_ear="Moonshade Earring",
xxx_ear="Alabaster Earring",
right_ear={ name="Boii Earring +1", augments={'System: 1 ID: 1676 Val: 0','Accuracy+11','Mag. Acc.+11','Crit.hit rate+3',}},

xxx_ring="Apeile ring +1",
xxx_ring="Murky Ring",
xxx_ring="Chirich Ring +1",
xxx_ring="Karieyh Ring +1",
xxx_ring="Moonbeam Ring",
xxx_ring="Defending Ring",
xxx_ring="Unyielding Ring",

back={ name="Cichol's Mantle", augments={'VIT+20','Accuracy+20 Attack+20','VIT+10','Weapon skill damage +10%','Damage taken-5%',}},
back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Damage taken-5%',}},
back={ name="Cichol's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Damage taken-5%',}},
back={ name="Cichol's Mantle", augments={'VIT+20','Eva.+20 /Mag. Eva.+20','VIT+10','Enmity+10','Magic dmg. taken-10%',}},

============================================================
--]]

function get_sets()

	

    sets.Idle = {
		head="Boii Mask +2",
        body="Boii Lorica +2",
        hands="Revelation Gaunt.",
        legs="Revelation Brais",
        feet="Hermes' Sandals",
        neck={ name="War. Beads +2", augments={'Path: A',}},
        waist="Plat. Mog. Belt", -- DT-3% HP+10% MEva+15 (v1.11)
		left_ear="Alabaster Earring",
		right_ear={ name="Boii Earring +1", augments={'System: 1 ID: 1676 Val: 0','Accuracy+11','Mag. Acc.+11','Crit.hit rate+3',}}, -- was Cessance (v1.12: Cessance stays left)
		left_ring="Karieyh Ring +1",
        right_ring="Warp Ring",
        back={ name="Cichol's Mantle", augments={'VIT+20','Accuracy+20 Attack+20','VIT+10','Weapon skill damage +10%','Damage taken-5%',}},
    }
	
	-- Job Ability Sets
    sets.JA = {}
        sets.JA.Aggressor = {
		head="Pumm. Mask +4", 
		body="Agoge Lorica +4",
	}
	sets.JA.Berserk = {
		body="Pumm. Lorica +4",
		feet="Agoge Calligae +4",		
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Damage taken-5%',}}, 
	}
    sets.JA.Defender = {
		hands="Agoge Mufflers +4",
	}	
    sets.JA['Mighty Strikes'] = {
		hands="Agoge Mufflers +4",
	}
    sets.JA.Retaliation = {
		hands="Pumm. Mufflers +4",
		feet="Boii Calligae +2",		-- Retaliation+28
	}	
    sets.JA['Blood Rage'] = {
		body="Boii Lorica +2",		-- Blood Rage duration +36
	}
    sets.JA.Restraint = {
		hands="Boii Mufflers +2",		-- Restraint+120
	}
    sets.JA.Warcry = {
		head="Agoge Mask +4",
	}
	sets.JA["Warrior's Charge"] = {
		legs="Agoge Cuisses +4",		-- Enhances "Warrior's Charge" effect (v1.13)
	}
	sets.Enmity = {
        head="Pumm. Mask +4",
        legs={ name="Odyssean Cuisses", augments={'Enmity+5','Damage taken-2%','Mag. Acc.+9 "Mag.Atk.Bns."+9',}},
        right_ring="Apeile ring +1",
		back={ name="Cichol's Mantle", augments={'VIT+20','Eva.+20 /Mag. Eva.+20','VIT+10','Enmity+10','Magic dmg. taken-10%',}},
    }
	sets.JA.Provoke = sets.Enmity


	-- Status Sets
	-- Doom set equips/locks automatically when Doomed. Manual toggle: gs c doom
	Doom_locked = false
	sets.Doom = { 
		legs="Shabti Cuisses",
		neck="Nicander's Necklace",
		waist="Gishdubar Sash",
		left_ring="Saida Ring",
		right_ring="Saida Ring",
	}

	-- Charm protection set. Toggle with: gs c charm  (locks these slots until toggled off)
	-- Right ring is used because left ring carries Chirich +1 (TP) / Karieyh +1 (WS).
	Charm_locked = false
	sets.Charm = {
		head="Lamia Garland",
		right_ring="Unyielding Ring",
	}

	-- Reduct Damage Taken set(s)
    DT_locked = false        -- toggled by gs c DT; persists through aftercast
    HP_DT_threshold = 50     -- auto-equip DT when HP% drops to or below this value
    sets.DT = {
        head="Boii Mask +2",
        body="Boii Lorica +2",
        hands="Revelation Gaunt.",
        legs="Revelation Brais",
        feet="Boii Calligae +2",
		neck={ name="War. Beads +2", augments={'Path: A',}},
        waist="Plat. Mog. Belt", -- DT-3% HP+10% MEva+15 (v1.11)
		left_ear="Alabaster Earring",
		right_ear={ name="Boii Earring +1", augments={'System: 1 ID: 1676 Val: 0','Accuracy+11','Mag. Acc.+11','Crit.hit rate+3',}}, -- was Cessance (v1.12: Cessance stays left)
        left_ring="Defending Ring",
        right_ring="Murky Ring",
        back={ name="Cichol's Mantle", augments={'VIT+20','Eva.+20 /Mag. Eva.+20','VIT+10','Enmity+10','Magic dmg. taken-10%',}},
    }


	-- Fast Casting set
    sets.FC = {
        -- head={ name="Valorous Mask", augments={'STR+6','Pet: Accuracy+17 Pet: Rng. Acc.+17',}},
		body={ name="Odyss. Chestplate", augments={'Accuracy+3 Attack+3','"Fast Cast"+2','Magic burst dmg.+9%',}},
    }


	-- TP building Sets
    sets.TP = {}
	TP_mode = 'Normal'
    -- sets.TP.Ragnarok = {main="Ragnarok"}
    -- sets.TP.Ukonvasara = {main="Ukonvasara"}	

	sets.TP.Normal = {
        head="Boii Mask +2",
        body="Agoge Lorica +4",
        hands="Flam. Manopolas +2",
        legs="Boii Cuisses +2",
        -- feet="Boii Calligae +2",	-- skipped: gear Haste would exceed the 25% cap; Gambieras keep DA+6/STP+6
        feet="Flam. Gambieras +2",
        neck={ name="War. Beads +2", augments={'Path: A',}},
        waist="Sailfi Belt +1",
        left_ear="Cessance Earring",
		right_ear={ name="Boii Earring +1", augments={'System: 1 ID: 1676 Val: 0','Accuracy+11','Mag. Acc.+11','Crit.hit rate+3',}},
        left_ring="Chirich Ring +1",
        right_ring="Ephramad's Ring", -- STR/DEX/AGI+10 Acc/Atk+20 PDL+10% (v1.11)
        back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Damage taken-5%',}},
    }
	sets.TP.Defense = {
		head="Boii Mask +2",
		body="Boii Lorica +2",
		hands="Revelation Gaunt.",
		legs="Revelation Brais",
		feet="Boii Calligae +2",
		neck={ name="War. Beads +2", augments={'Path: A',}},
		waist="Plat. Mog. Belt", -- DT-3% HP+10% MEva+15 (v1.11)
        left_ear="Alabaster Earring",
		right_ear={ name="Boii Earring +1", augments={'System: 1 ID: 1676 Val: 0','Accuracy+11','Mag. Acc.+11','Crit.hit rate+3',}},
		left_ring="Chirich Ring +1",
		right_ring="Moonbeam Ring",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Damage taken-5%',}},
	}
	sets.TP.Acc = {
		head="Pumm. Mask +4",
		body="Pumm. Lorica +4",
		hands="Pumm. Mufflers +4",
		legs="Pumm. Cuisses +4",
		feet="Pumm. Calligae +4",
		neck={ name="War. Beads +2", augments={'Path: A',}},
		waist="Sailfi Belt +1",
        left_ear="Cessance Earring",
		right_ear={ name="Boii Earring +1", augments={'System: 1 ID: 1676 Val: 0','Accuracy+11','Mag. Acc.+11','Crit.hit rate+3',}},
		left_ring="Chirich Ring +1",
		right_ring="Ephramad's Ring", -- STR/DEX/AGI+10 Acc/Atk+20 PDL+10% (v1.11)
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Damage taken-5%',}},
	}
	

	-- Weapon Skill Sets, first one is the default if not specified below
    sets.WS = {
        head="Pumm. Mask +4",
        body="Pumm. Lorica +4",
        hands="Agoge Mufflers +4",
        legs={ name="Odyssean Cuisses", augments={'MND+12','Attack+19','Weapon skill damage +7%',}},
        feet="Sulev. Leggings +2",
        neck="Fotia Gorget",
        waist="Fotia Belt",
        left_ear="Thrud Earring",
        right_ear="Moonshade Earring",
        left_ring="Karieyh Ring +1",
        right_ring="Ephramad's Ring", -- STR/DEX/AGI+10 Acc/Atk+20 PDL+10% (v1.11)
        back={ name="Cichol's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Damage taken-5%',}},
    }
	
    sets.WS['Full Break'] = {
        head="Pumm. Mask +4",
        body="Pumm. Lorica +4",	
        hands="Pumm. Mufflers +4",
        legs="Pumm. Cuisses +4",
        feet="Pumm. Calligae +4",
        neck={ name="War. Beads +2", augments={'Path: A',}},
        waist="Fotia Belt",
        left_ear="Alabaster Earring",
		right_ear={ name="Boii Earring +1", augments={'System: 1 ID: 1676 Val: 0','Accuracy+11','Mag. Acc.+11','Crit.hit rate+3',}},
        left_ring="Chirich Ring +1",
        right_ring="Ephramad's Ring", -- STR/DEX/AGI+10 Acc/Atk+20 PDL+10% (v1.11)
        back={ name="Cichol's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Damage taken-5%',}},
    }
	
    sets.WS["Upheaval"] = {
        head="Agoge Mask +4",
        body="Pumm. Lorica +4",	
        hands="Boii Mufflers +2",
        legs="Boii Cuisses +2",
        feet="Agoge Calligae +4",
        neck="Fotia Gorget",
        waist="Sailfi Belt +1",
        left_ear="Thrud Earring",
        right_ear="Moonshade Earring",
        left_ring="Karieyh Ring +1",
        right_ring="Ephramad's Ring", -- STR/DEX/AGI+10 Acc/Atk+20 PDL+10% (v1.11)
        back={ name="Cichol's Mantle", augments={'VIT+20','Accuracy+20 Attack+20','VIT+10','Weapon skill damage +10%','Damage taken-5%',}},
    }


    sets.WS["Fell Cleave"] = {
        head="Pumm. Mask +4",
        body="Pumm. Lorica +4",	
        hands="Boii Mufflers +2",
        legs="Boii Cuisses +2",
        feet="Agoge Calligae +4",
        neck="Fotia Gorget",
        waist="Fotia Belt",
        left_ear="Thrud Earring",
        right_ear="Moonshade Earring",
        left_ring="Karieyh Ring +1",
        right_ring="Ephramad's Ring", -- STR/DEX/AGI+10 Acc/Atk+20 PDL+10% (v1.11)
        back={ name="Cichol's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Damage taken-5%',}},
    }
    sets.WS["Steel Cyclone"] = {
        head="Pumm. Mask +4",
        body="Pumm. Lorica +4",	
        hands="Boii Mufflers +2",
        legs={ name="Odyssean Cuisses", augments={'"Occult Acumen"+5','STR+3','Weapon skill damage +9%',}},
        feet="Agoge Calligae +4",
        neck="Fotia Gorget",
        waist="Fotia Belt",
        left_ear="Thrud Earring",
        right_ear="Moonshade Earring",
        left_ring="Karieyh Ring +1",
        right_ring="Ephramad's Ring", -- STR/DEX/AGI+10 Acc/Atk+20 PDL+10% (v1.11)
        back={ name="Cichol's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Damage taken-5%',}},
    }
	
	
    sets.WS["Ukko's Fury"] = {
        head="Revelation Masque",
        body="Pumm. Lorica +4",
        hands="Agoge Mufflers +4",
		legs="Revelation Brais",
        feet="Revelation Sab.",
        neck={ name="War. Beads +2", augments={'Path: A',}},
        waist="Fotia Belt",
        left_ear="Thrud Earring",
        right_ear={ name="Boii Earring +1", augments={'System: 1 ID: 1676 Val: 0','Accuracy+11','Mag. Acc.+11','Crit.hit rate+3',}},
        left_ring="Karieyh Ring +1",
        right_ring="Ephramad's Ring", -- STR/DEX/AGI+10 Acc/Atk+20 PDL+10% (v1.11)
        back={ name="Cichol's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Damage taken-5%',}},
    }
	sets.WS["King's Justice"] = {
		head="Flam. Zucchetto +2",
		body="Pumm. Lorica +4",
        hands="Agoge Mufflers +4",
        legs="Boii Cuisses +2",
        feet="Agoge Calligae +4",
        neck="Fotia Gorget",
        waist="Fotia Belt",
        left_ear="Thrud Earring",
        right_ear={ name="Boii Earring +1", augments={'System: 1 ID: 1676 Val: 0','Accuracy+11','Mag. Acc.+11','Crit.hit rate+3',}},
        left_ring="Chirich Ring +1",
        right_ring="Ephramad's Ring", -- STR/DEX/AGI+10 Acc/Atk+20 PDL+10% (v1.11)
        back={ name="Cichol's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Damage taken-5%',}},
	}
    
	
	-- sets.WS['Raging Rush'] = {}
    -- sets.WS["Savage Blade"] = {}
    -- sets.WS.Resolution = {}
    sets.WS.Gavialis = {head="Gavialis Helm"}

end

-- Returns the correct engaged set based on DT lock and current HP.
-- All aftercast/status_change paths call this so the logic lives in one place.
function get_current_set()
    if DT_locked or (player.hpp and player.hpp <= HP_DT_threshold) then
        return sets.DT
    end
    return sets.TP[TP_mode]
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
    if spell.cast_time then
        equip(sets.FC)
    end
end



function midcast(spell)
    if sets.JA[spell.english] then
        equip(sets.JA[spell.english])
    elseif spell.type == 'WeaponSkill' then
        local ws_set = sets.WS[spell.english] or sets.WS
        equip(ws_set)
        if ws_set.Gavialis and ws_set.Gavialis[world.day] then
            equip(sets.WS.Gavialis)
        end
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
        -- Cycle through Normal -> DT -> Acc. Also clears any manual DT lock.
        DT_locked = false
        if TP_mode == 'Acc' then
            TP_mode = 'Normal'
        elseif TP_mode == 'Normal' then
            TP_mode = 'Defense'
        elseif TP_mode == 'Defense' then
            TP_mode = 'Acc'
        end
        windower.add_to_chat(8, 'TP mode: ' .. TP_mode)
        equip(sets.TP[TP_mode])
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
