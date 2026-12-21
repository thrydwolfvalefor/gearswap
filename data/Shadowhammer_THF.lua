include('organizer-lib')

--[[
============================================================
SHADOWHAMMER_THF GearSwap file v1.13
v1.00 First THF file, built from Shadowhammer_WAR.lua v1.06 (same layout and
      commands: gs c TP / DT / charm / doom / unlock). Sets from a scan of
      Shadowhammer's THF gear (findAll, 2026-11-23). Added for THF:
        gs c weapon -- cycle weapon sets: None (default, never touches
                       main/sub, so AutoAttack's Dread Spikes swaps and Magian
                       trial weapons are left alone) -> Tauret -> Trial
                       (Khandroma) -> Naegling
        gs c th     -- Treasure Hunter gear on/off in the engaged set
      WS sets: Rudra's Storm, Shark Bite, Evisceration, Exenterator,
      Aeolian Edge, Savage Blade. Trick Attack up at the WS -> Pillager's
      Armlets +4 ("Trick Attack"+20). JA sets: Steal, Mug, Despoil, Flee,
      Hide, Accomplice, Collaborator, Provoke (enmity).
v1.01 Ammo is left alone while a ranged weapon is equipped (Mark, 2026-11-28:
      "he has that for pulling, so leave it as is"). With nothing in the
      range slot, ammo swaps by set/mode as before. Every equip goes through
      equip_set(), which drops the ammo slot from the set when range isn't
      empty. TH set: Skulk. Poulaines +1 (Mark's edit), Per. Lucky Egg back
      in -- it only goes on when no ranged weapon is worn.
v1.02 Skulker's pieces from //find (2026-11-28): Bonnet +1, Poulaines +1,
      Vest, Armlets, Culottes (base Skulk. Poulaines is gone).
        * Despoil: Skulk. Poulaines +1 ("Despoil" effect +6) + Skulker's
          Culottes ("Despoil"+7) -- was the base Poulaines, no longer owned.
        * Sneak Attack up at the WS (and no Trick Attack) -> Skulker's
          Armlets ("Sneak Attack"+20). Trick Attack, or both, -> Pillager's
          Armlets +4 as before.
        * Conspirator JA set: Skulker's Vest ("Augments Conspirator").
        * ALL GEAR list updated.
v1.03 Skulker's Vest is now +1 (//find 2026-12-01); Armlets / Culottes go
      to +1 next. best_owned() picks the first of several names found in
      your inventory / wardrobes when the file loads, so the Skulker's
      slots use the +1 once you have it (//gs reload) and the base piece
      until then: Conspirator body, Sneak Attack WS hands, Despoil legs.
v1.04 Full Skulker's +1 set (//find 2026-12-01 afternoon): Skulk. Armlets +1
      ("Sneak Attack"+25, Acc+22 Atk+25) and Skulk. Culottes +1 ("Despoil"+9,
      crit+5) now named directly -- v1.03's best_owned() could fall back to
      the base pieces (no longer owned) if GearSwap loaded before your bags
      on login. best_owned() removed. Review: the +1 set stays out of TP / WS
      / idle -- per slot it gives up ~15% Triple Attack and ~190 Accuracy
      against Pillager's +4 / Plun. Poulaines +1, more than its "Augments
      Triple Attack" set bonus can return. Used for: Sneak Attack WS hands,
      Despoil, Conspirator, Accomplice / Collaborator, TH feet.
v1.05 WS cape (Toutatis's Cape, 2 owned now) and Skulker's Bonnet +2 (picked up
      2026-12-12; TA+5, Acc/Atk+51, Accomplice/Collaborator+18, Haste+8).
        * Bonnet +2 -> TP.Normal head, Accomplice, Collaborator. Not in WS sets
          (Pill. Bonnet +4 has WSD+9; Mummu Bonnet +2 has crit rate).
        * New Cape_WS variable (top of get_sets) is the DEX/WSD cape for Rudra's
          Storm, Shark Bite, Evisceration / default WS and Aeolian Edge. Exenterator
          (AGI) keeps the TP cape; Savage Blade (STR/MND) keeps Alabaster Mantle.
          //findall can't see augments, so Cape_WS is still the plain name --
          paste the cape's full augments line there (//gs export) so GearSwap
          picks the right one of the two capes.
v1.06 Both Toutatis's Capes named by augments (Mark, 2026-12-12: WS cape
      exported with //gs export). With a plain name GearSwap keeps whichever
      Toutatis's Cape is already on, so after a WS the WS cape stayed on for
      TP / idle / DT.
        * Cape_WS = the exported line: DEX+20, Acc+20 Atk+20, DEX+10, WSD+10%,
          PDT-10%.
        * Cape_TP = the other Toutatis's Cape, found at load: tp_cape() reads
          its augments from your inventory / wardrobes (GearSwap's own extdata)
          and names it by them. Chat shows "GearSwap: TP cape = ..." on load.
          If it has no augments it is told apart by its wardrobe instead
          (move the two capes to different wardrobes); if it can't be told
          apart, chat says so. gs c capes shows both again.
        * Idle, DT, TP (Normal / Defense / Acc) and Exenterator use Cape_TP.
          WS sets that used Cape_WS keep it.
v1.07 Skulker's Vest +2 (//find 2026-12-14; the Vest +1 is gone): WSD+8%,
      Acc/Atk+54, STR+35 DEX+46, Dagger skill+33.
        * Rudra's Storm body (so Shark Bite and Savage Blade too, which build
          on it) and Aeolian Edge body: was Pill. Vest +4 (crit dmg+6, TA+7,
          no WSD) -- WSD+8% counts on every single-hit / magical WS.
        * Conspirator: Vest +2 (was the Vest +1, no longer owned).
        * Unchanged: TP / idle / DT keep Pill. Vest +4 (TA+7, Acc+70);
          Evisceration and Exenterator keep Mummu Jacket +2 (crit rate+9,
          Mummu set bonus).
v1.08 Relic augments from the new //find gear log (findAll v2.1.0,
      2026-12-14): the Plunderer's pieces carry job ability augments.
        * Feint: Plun. Culottes +1 (Enhances "Feint" effect) -- AutoAttack
          uses Feint every fight.
        * Steal: + Plun. Bonnet +1 (Enhances "Aura Steal" effect).
        * Perfect Dodge: Plun. Armlets +2 (Enhances "Perfect Dodge" effect).
        * Assassin's Charge: Plun. Poulaines +1 (Enhances "Assassin's Charge").
        * Checked: all 58 items the sets use are in inventory / wardrobes;
          both Toutatis's Capes' augments match Cape_WS / the TP cape found
          at load.
v1.09 Skulk. Armlets +2 (2026-12-15): DEX+48, Acc+52 Atk+62, "Sneak Attack"
      +28, Damage taken-10%, Haste+5%.
        * Sneak Attack up at a WS -> Armlets +2 (was the +1, SA+25).
        * Idle, DT and TP Defense hands -> Armlets +2 for its DT-10%
          (DT set now ~45% with Defending / Murky / Alabaster / Collar / Kecks).
        * Unchanged: TP Normal / Acc and Rudra's Storm keep Pill. Armlets +4
          (Dual Wield+5, Acc+58, crit dmg+4); Trick Attack keeps it too.
v1.10 Fickblix's Ring (2026-12-19): "Double Attack"+10, Subtle Blow+10 (its
      Acc / Magic Acc / Damage lines are pet only). Right ring, was Moonbeam
      (Acc/Atk+5, STP+3, DT-4): TP Normal, default WS / Evisceration,
      Rudra's Storm (so Shark Bite and Savage Blade), Exenterator.
      Kept Moonbeam / Chirich in TP Defense and Acc; Aeolian Edge (magical,
      no Double Attack) keeps Moonbeam.
v1.11 Ephramad's Ring chosen instead of Fickblix's Ring (Mark, 2026-12-19:
      VR 11-2 pick; STR/DEX/AGI+10, Acc/Atk+20, Physical damage limit+10%),
      and Plat. Mog. Belt (VR 11-1: HP+10%, Magic Evasion+15, DT-3%).
        * Ephramad's Ring (right ring) wherever v1.10 had Fickblix's: TP
          Normal, default WS / Evisceration, Rudra's Storm (so Shark Bite,
          Savage Blade), Exenterator. Also TP Acc (was Chirich Ring, Acc+7)
          and Aeolian Edge (was Moonbeam; DEX+10).
        * Plat. Mog. Belt: Idle, DT and TP Defense waist (was Sailfi Belt +1).
          Cornelia's Belt (STR+10, Haste+10%, Counter+5) not used: gear Haste
          is already over the 25% cap, Sailfi / Kentarch / Fotia stay.

v1.12 Earrings / rings kept on one side in every set (no item moves between slots):
        * TP.Normal: Brutal -> left ear, Cessance -> right (Cessance is right in TP.Acc /
          TP.Defense). Same gear, sides only.
      Rule (Mark, 2026-12-19): an earring / ring never moves between the left and right slot
      across sets (GearSwap can skip it as 'already worn' and leave a slot empty).
v1.13 Full Skulker's +2 set (2026-12-21 //find gear log): Skulk. Culottes +2 (last
      piece: "Despoil"+11, crit rate+6%, DT-12%, Acc/Atk+53) and Skulk. Poulaines +2
      ("Treasure Hunter"+4, "Despoil" effect +7, DT-10%, Acc/Atk+50). The Culottes +1,
      Poulaines +1, Bonnet +1 and Armlets +1 are gone (removed from ALL GEAR).
        * Despoil: Culottes +2 + Poulaines +2 (both +1s were still named here).
        * TH set feet: Poulaines +2 (TH+4, was the +1 TH+3).
        * Idle / DT legs: Culottes +2 (DT-12, was Mummu Kecks +2 DT-5). Feet stay
          Pill. Poulaines +4 for movement speed+18% (DT set is ~55%, past the 50% cap).
        * TP Defense: head Skulker's Bonnet +2 (TA+5, PDL+7, was Pill. Bonnet +4),
          legs Culottes +2, feet Poulaines +2 (was Plun. Poulaines +1). DT ~54%
          (cap 50%) and 4 Skulker's pieces on.
        * Unchanged on purpose: TP Normal keeps Pill. Culottes +4 (TA+5, crit dmg+5,
          Acc+64) and Plun. Poulaines +1 (TA+3, TA damage+7); WS sets keep Mummu /
          Pillager's. No earring or ring moved.
============================================================



============================================================
ALL GEAR (reference only — not equipped directly, for building
the Sets below). Update this list as gear is upgraded/replaced.
============================================================
main/sub:   Tauret (Evisceration +50% main hand), Kaja Knife, Gandring (TH+3),
            Skinflayer, Malevolence, Voluspa Knife, Khandroma (Magian trial,
            Rudra's Storm), Naegling (Savage Blade)
range:      Halakaala
ammo:       Aurgelmir Orb (STP+4), Voluspa Tathlum (Acc/Atk+10), Oshasha's Treatise (WSD+3),
            Per. Lucky Egg (TH+1)

head="Pill. Bonnet +4",        -- WSD+9 crit dmg+5 Acc+63 Haste+8
head="Skulker's Bonnet +2",    -- TA+5 Acc/Atk+51 Accomplice/Collaborator+18 Haste+8 (v1.05)
body="Skulker's Vest +2",      -- WSD+8% Acc/Atk+54 STR+35 DEX+46 Dagger skill+33, Augments Conspirator (v1.07)
hands="Skulk. Armlets +2",     -- "Sneak Attack"+28 Acc+52 Atk+62 DEX+48 DT-10% (v1.09)
legs="Skulk. Culottes +2",     -- "Despoil"+11 crit rate+6 DT-12% Acc/Atk+53 STR+39 (v1.13; the +1 is gone)
head="Mummu Bonnet +2",        -- crit rate+5 DEX+39
head="Plun. Bonnet +1",        -- Mug+3 Enmity+5

body="Pill. Vest +4",          -- TA+7 crit dmg+6 Acc+70 Hide
body="Mummu Jacket +2",        -- crit rate+9 DEX+48 STP+6
body="Plunderer's Vest +1",    -- crit rate+4 crit dmg+3 Enmity+7

hands="Pill. Armlets +4",      -- DW+5 "Trick Attack"+20 crit dmg+4 Acc+58
hands="Mummu Wrists +2",       -- DA+6 crit rate+6 DEX+53
hands="Plun. Armlets +2",      -- TH+3 Attack+48
hands="Floral Gauntlets",      -- DW+5
hands="Leyline Gloves",        -- MAB+15 Fast Cast+5

legs="Pill. Culottes +4",      -- TA+5 crit dmg+5 STR+39 Acc+64 Atk+35
legs="Mummu Kecks +2",         -- crit rate+7 DT-5
legs="Plun. Culottes +1",      -- Enmity+7, Enhances "Feint" effect (v1.08)
legs="Ta'lab Trousers",        -- TA+3

feet="Pill. Poulaines +4",     -- Steal+15 Flee movement speed+18% Acc+62
feet="Mummu Gamash. +2",       -- crit rate+5 AGI+57
feet="Plun. Poulaines +1",     -- TA+3 TA damage+7
feet="Skulk. Poulaines +2",    -- TH+4 "Despoil" effect +7 DT-10% Acc/Atk+50 AGI+52 (v1.13; the +1 is gone)

neck="Asn. Gorget +2",         -- Acc+25 TA damage+5 (Rudra's Storm BiS neck)
neck="Fotia Gorget",
neck="Rep. Plat. Medal",       -- STR+10 Attack+30
neck="Elite Royal Collar",     -- DT-5
neck="Sanctity Necklace",      -- MAB+10

waist="Sailfi Belt +1",        -- Haste+9 TA+2
waist="Kentarch Belt +1",      -- DA+3 Acc+14
waist="Fotia Belt",

xxx_ear="Moonshade Earring", "Odr Earring" (DEX+10 crit+5), "Cessance Earring", "Brutal Earring",
        "Eabani Earring" (DW+4), "Alabaster Earring" (DT-5), "Crematio Earring" (MAB+6)

xxx_ring="Chirich Ring +1", "Chirich Ring", "Karieyh Ring +1" (WSD+4), "Moonbeam Ring",
         "Defending Ring", "Murky Ring", "Saida Ring", "Unyielding Ring", "Warp Ring"

back="Toutatis's Cape",        -- x2: WS cape (DEX+20 Acc/Atk+20 DEX+10 WSD+10% PDT-10%) + TP cape (found by augments at load, v1.06)
                                  put the WS cape's augments line in Cape_WS below (from //gs export)
back="Alabaster Mantle",       -- WSD+11

============================================================
--]]

-- v1.06: find the Toutatis's Cape that is NOT the WS cape and name it by its
-- augments (or by its wardrobe if it has none), so GearSwap can tell the two
-- apart. Uses GearSwap's own extdata (gearswap.extdata); never errors.
TOUTATIS_ID = 26251
TP_cape_note = nil
function tp_cape()
    local plain = "Toutatis's Cape"
    local ok, result = pcall(function()
        local ext = gearswap and gearswap.extdata
        local items = windower.ffxi.get_items()
        if not ext or not items then return nil end
        local found = {}
        for _, bag in ipairs({'inventory', 'wardrobe', 'wardrobe2', 'wardrobe3', 'wardrobe4',
                              'wardrobe5', 'wardrobe6', 'wardrobe7', 'wardrobe8'}) do
            for _, it in ipairs(type(items[bag]) == 'table' and items[bag] or {}) do
                if type(it) == 'table' and it.id == TOUTATIS_ID then
                    local d = ext.decode(it) or {}
                    local aug = {}
                    for _, a in ipairs(type(d.augments) == 'table' and d.augments or {}) do
                        if type(a) == 'string' and a ~= '' and a ~= 'none' then aug[#aug + 1] = a end
                    end
                    found[#found + 1] = {bag = bag, aug = aug,
                        ws = #aug > 0 and ext.compare_augments(Cape_WS.augments, aug) or false}
                end
            end
        end
        local ws_bag
        for _, c in ipairs(found) do if c.ws then ws_bag = c.bag end end
        for _, c in ipairs(found) do
            if not c.ws then
                if #c.aug > 0 then
                    TP_cape_note = 'TP cape = ' .. table.concat(c.aug, ', ')
                    return {name = plain, augments = c.aug}
                elseif c.bag ~= ws_bag then
                    TP_cape_note = 'TP cape = the unaugmented one in ' .. c.bag
                    return {name = plain, bag = c.bag}
                else
                    TP_cape_note = 'TP cape has no augments and is in the same wardrobe as the WS cape (' ..
                        c.bag .. ') -- move one of them to another wardrobe and //gs reload'
                    return nil
                end
            end
        end
        TP_cape_note = (#found == 0) and 'no Toutatis\'s Cape found in your bags yet -- //gs reload once they load'
            or 'only the WS cape was found -- TP sets use it too'
        return nil
    end)
    if ok and result then return result end
    if not ok then TP_cape_note = 'TP cape check failed: ' .. tostring(result) end
    return plain
end

function get_sets()

    -- v1.06: both capes are "Toutatis's Cape", so each is named by its augments.
    -- WS cape from //gs export (2026-12-12):
    Cape_WS = { name="Toutatis's Cape", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}}
    -- TP cape: the other Toutatis's Cape, read from your bags (see tp_cape())
    Cape_TP = tp_cape()


    -- Weapon sets. 'None' never touches main/sub (default): AutoAttack's Dread
    -- Spikes level-1 weapon swap and Magian trial weapons stay as you set them.
    -- gs c weapon cycles them.
    Weapon_modes = {'None', 'Tauret', 'Trial', 'Naegling'}
    Weapon_mode = 'None'
    sets.Weapons = {}
    sets.Weapons.Tauret   = {main="Tauret",    sub="Gandring"}
    sets.Weapons.Trial    = {main="Khandroma", sub="Tauret"}
    sets.Weapons.Naegling = {main="Naegling",  sub="Gandring"}

    sets.Idle = {
        ammo="Aurgelmir Orb",
        head="Pill. Bonnet +4",
        body="Pill. Vest +4",
        hands="Skulk. Armlets +2",    -- DT-10% (v1.09)
        legs="Skulk. Culottes +2",    -- DT-12% (v1.13; was Mummu Kecks +2, DT-5%)
        feet="Pill. Poulaines +4",    -- movement speed+18%
        neck="Elite Royal Collar",
        waist="Plat. Mog. Belt", -- DT-3% HP+10% MEva+15 (v1.11)
        left_ear="Alabaster Earring",
        right_ear="Eabani Earring",
        left_ring="Defending Ring",
        right_ring="Warp Ring",
        back=Cape_TP,
    }

    -- Job Ability Sets
    sets.JA = {}
    sets.JA.Steal        = {head="Plun. Bonnet +1", feet="Pill. Poulaines +4"}   -- v1.08: Bonnet = Enhances "Aura Steal"
    sets.JA.Flee         = {feet="Pill. Poulaines +4"}
    sets.JA.Hide         = {body="Pill. Vest +4"}
    sets.JA.Mug          = {head="Plun. Bonnet +1"}
    sets.JA.Despoil      = {legs="Skulk. Culottes +2", feet="Skulk. Poulaines +2"}   -- v1.13: Despoil+11 / Despoil effect+7
    sets.JA.Conspirator  = {body="Skulker's Vest +2"}
    sets.JA.Accomplice   = {head="Skulker's Bonnet +2"}
    sets.JA.Collaborator = {head="Skulker's Bonnet +2"}
    -- v1.08: Plunderer's relic augments (//find gear log)
    sets.JA.Feint                 = {legs="Plun. Culottes +1"}    -- Enhances "Feint" effect
    sets.JA['Perfect Dodge']      = {hands="Plun. Armlets +2"}    -- Enhances "Perfect Dodge" effect
    sets.JA["Assassin's Charge"]  = {feet="Plun. Poulaines +1"}   -- Enhances "Assassin's Charge" effect
    sets.Enmity = {
        head="Plun. Bonnet +1",
        body="Plunderer's Vest +1",
        legs="Plun. Culottes +1",
        feet="Plun. Poulaines +1",
    }
    sets.JA.Provoke = sets.Enmity

    -- Worn on the WS when the buff is up (overlays the WS set)
    sets.Buff = {}
    sets.Buff['Sneak Attack'] = {hands="Skulk. Armlets +2"}  -- "Sneak Attack"+28 (v1.09; was the +1)
    sets.Buff['Trick Attack'] = {hands="Pill. Armlets +4"}   -- "Trick Attack"+20 (wins when both are up)

    -- Treasure Hunter (gs c th): laid over the engaged set while on
    TH_on = false
    sets.TH = {
        ammo="Per. Lucky Egg",          -- only without a ranged weapon (v1.01)
        hands="Plun. Armlets +2",
        feet="Skulk. Poulaines +2",     -- TH+4 (v1.13; was the +1, TH+3)
    }

    -- Status Sets
    -- Doom set equips/locks automatically when Doomed. Manual toggle: gs c doom
    Doom_locked = false
    sets.Doom = {
        neck="Nicander's Necklace",
        waist="Gishdubar Sash",
        left_ring="Saida Ring",
        right_ring="Saida Ring",
    }

    -- Charm protection set. Toggle with: gs c charm  (locks these slots until toggled off)
    Charm_locked = false
    sets.Charm = {
        head="Lamia Garland",
        right_ring="Unyielding Ring",
    }

    -- Reduce Damage Taken set(s)
    DT_locked = false        -- toggled by gs c DT; persists through aftercast
    HP_DT_threshold = 50     -- auto-equip DT when HP% drops to or below this value
    sets.DT = {
        ammo="Aurgelmir Orb",
        head="Pill. Bonnet +4",
        body="Pill. Vest +4",
        hands="Skulk. Armlets +2",    -- DT-10% (v1.09)
        legs="Skulk. Culottes +2",    -- DT-12 (v1.13; was Mummu Kecks +2, DT-5)
        feet="Pill. Poulaines +4",    -- movement speed+18% (DT is already past the -50% cap)
        neck="Elite Royal Collar",    -- DT-5
        waist="Plat. Mog. Belt", -- DT-3% HP+10% MEva+15 (v1.11)
        left_ear="Alabaster Earring", -- DT-5
        right_ear="Eabani Earring",
        left_ring="Defending Ring",   -- DT-10
        right_ring="Murky Ring",      -- DT-10
        back=Cape_TP,
    }

    -- Fast Casting set
    sets.FC = {
        hands="Leyline Gloves",
        neck="Voltsurge Torque",
    }

    -- TP building Sets
    sets.TP = {}
    TP_mode = 'Normal'

    sets.TP.Normal = {
        ammo="Aurgelmir Orb",
        head="Skulker's Bonnet +2",
        body="Pill. Vest +4",
        hands="Pill. Armlets +4",
        legs="Pill. Culottes +4",
        feet="Plun. Poulaines +1",
        neck="Asn. Gorget +2",
        waist="Sailfi Belt +1",
        left_ear="Brutal Earring",
        right_ear="Cessance Earring",
        left_ring="Chirich Ring +1",
        right_ring="Ephramad's Ring", -- STR/DEX/AGI+10 Acc/Atk+20 PDL+10% (v1.11)
        back=Cape_TP,
    }
    sets.TP.Defense = {
        ammo="Aurgelmir Orb",
        head="Skulker's Bonnet +2",   -- TA+5 Acc/Atk+51 PDL+7% (v1.13; was Pill. Bonnet +4)
        body="Pill. Vest +4",
        hands="Skulk. Armlets +2",    -- DT-10% (v1.09)
        legs="Skulk. Culottes +2",    -- DT-12% crit rate+6 (v1.13; was Mummu Kecks +2, DT-5%)
        feet="Skulk. Poulaines +2",   -- DT-10% Acc/Atk+50 (v1.13; was Plun. Poulaines +1)
        neck="Asn. Gorget +2",
        waist="Plat. Mog. Belt", -- DT-3% HP+10% MEva+15 (v1.11)
        left_ear="Alabaster Earring",
        right_ear="Cessance Earring",
        left_ring="Defending Ring",
        right_ring="Moonbeam Ring",
        back=Cape_TP,
    }
    sets.TP.Acc = {
        ammo="Voluspa Tathlum",
        head="Pill. Bonnet +4",
        body="Pill. Vest +4",
        hands="Pill. Armlets +4",
        legs="Pill. Culottes +4",
        feet="Pill. Poulaines +4",
        neck="Asn. Gorget +2",
        waist="Kentarch Belt +1",
        left_ear="Odr Earring",
        right_ear="Cessance Earring",
        left_ring="Chirich Ring +1",
        right_ring="Ephramad's Ring", -- STR/DEX/AGI+10 Acc/Atk+20 PDL+10% (v1.11)
        back=Cape_TP,
    }

    -- Weapon Skill Sets, first one is the default if not specified below
    -- (default = multi-hit crit, like Evisceration)
    sets.WS = {
        ammo="Voluspa Tathlum",
        head="Mummu Bonnet +2",
        body="Mummu Jacket +2",
        hands="Mummu Wrists +2",
        legs="Mummu Kecks +2",
        feet="Mummu Gamash. +2",
        neck="Fotia Gorget",
        waist="Fotia Belt",
        left_ear="Odr Earring",
        right_ear="Moonshade Earring",
        left_ring="Karieyh Ring +1",
        right_ring="Ephramad's Ring", -- STR/DEX/AGI+10 Acc/Atk+20 PDL+10% (v1.11)
        back=Cape_WS,
    }

    -- Rudra's Storm: 1 hit, DEX 80%, weapon skill damage. Sneak Attack makes it
    -- crit, so crit damage counts too; DA/TA can add hits (Kentarch Belt +1).
    sets.WS["Rudra's Storm"] = {
        ammo="Oshasha's Treatise",     -- WSD+3
        head="Pill. Bonnet +4",        -- WSD+9 crit dmg+5
        body="Skulker's Vest +2",      -- WSD+8% Acc/Atk+54 (v1.07; was Pill. Vest +4)
        hands="Pill. Armlets +4",      -- crit dmg+4 DEX+50
        legs="Pill. Culottes +4",      -- crit dmg+5 TA+5
        feet="Pill. Poulaines +4",     -- DEX+39 Acc+62
        neck="Asn. Gorget +2",
        waist="Kentarch Belt +1",
        left_ear="Odr Earring",
        right_ear="Moonshade Earring",
        left_ring="Karieyh Ring +1",   -- WSD+4
        right_ring="Ephramad's Ring", -- STR/DEX/AGI+10 Acc/Atk+20 PDL+10% (v1.11)
        back=Cape_WS,                 -- WS cape (v1.05); was Alabaster Mantle WSD+11
    }

    -- Shark Bite: 2 hits, DEX 40% AGI 40%, weapon skill damage
    sets.WS["Shark Bite"] = set_combine(sets.WS["Rudra's Storm"], {})

    -- Evisceration: 5 hits, crit rate grows with TP -> crit rate + DEX (full Mummu +2 set bonus)
    sets.WS["Evisceration"] = set_combine(sets.WS, {})

    -- Exenterator: 4 hits, AGI 73-85%
    sets.WS["Exenterator"] = {
        ammo="Voluspa Tathlum",
        head="Pill. Bonnet +4",        -- AGI+42
        body="Mummu Jacket +2",        -- AGI+44
        hands="Pill. Armlets +4",
        legs="Mummu Kecks +2",         -- AGI+45
        feet="Mummu Gamash. +2",       -- AGI+57
        neck="Fotia Gorget",
        waist="Fotia Belt",
        left_ear="Odr Earring",
        right_ear="Moonshade Earring",
        left_ring="Karieyh Ring +1",
        right_ring="Ephramad's Ring", -- STR/DEX/AGI+10 Acc/Atk+20 PDL+10% (v1.11)
        back=Cape_TP,
    }

    -- Aeolian Edge: magical (DEX 40% INT 40%), magic attack bonus
    sets.WS["Aeolian Edge"] = {
        ammo="Voluspa Tathlum",
        head="Pill. Bonnet +4",
        body="Skulker's Vest +2",      -- WSD+8% (v1.07; was Pill. Vest +4)
        hands="Leyline Gloves",        -- MAB+15
        legs="Pill. Culottes +4",
        feet="Pill. Poulaines +4",
        neck="Sanctity Necklace",      -- MAB+10
        waist="Fotia Belt",
        left_ear="Crematio Earring",   -- MAB+6
        right_ear="Moonshade Earring",
        left_ring="Karieyh Ring +1",
        right_ring="Ephramad's Ring", -- STR/DEX/AGI+10 Acc/Atk+20 PDL+10% (v1.11)
        back=Cape_WS,
    }

    -- Savage Blade (Naegling): STR 50% MND 50%, weapon skill damage
    sets.WS["Savage Blade"] = set_combine(sets.WS["Rudra's Storm"], {
        back="Alabaster Mantle",       -- WSD+11 (STR/MND WS: not the DEX WS cape)
        neck="Rep. Plat. Medal",       -- STR+10 Attack+30
        waist="Sailfi Belt +1",
    })

    -- v1.06: say which TP cape was found
    if TP_cape_note then windower.add_to_chat(8, 'GearSwap: ' .. TP_cape_note) end
end

-- v1.01: a ranged weapon (pulling) keeps whatever ammo is in; with the range
-- slot empty the set's ammo goes on as usual.
function ranged_equipped()
    local r = player and player.equipment and player.equipment.range
    return r ~= nil and r ~= '' and r ~= 'empty'
end
function equip_set(set)
    if not set then return end
    if set.ammo and ranged_equipped() then
        local s = {}
        for slot, item in pairs(set) do
            if slot ~= 'ammo' then s[slot] = item end
        end
        set = s
    end
    equip(set)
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
    if w then equip_set(w) end
end

function precast(spell)
    if buffactive['Doom'] then
        for slot,_ in pairs(sets.Doom) do enable(slot) end  -- Doom overrides a Charm lock
        equip_set(sets.Doom)
        send_command('@input /p Doomed, please Cursna.')
        for slot,_ in pairs(sets.Doom) do
            disable(slot)
        end
        return  -- Don't do anything else in precast while Doomed
    end
    if spell.cast_time then
        equip_set(sets.FC)
    end
end



function midcast(spell)
    if sets.JA[spell.english] then
        equip_set(sets.JA[spell.english])
    elseif spell.type == 'WeaponSkill' then
        local ws_set = sets.WS[spell.english] or sets.WS
        equip_set(ws_set)
        if buffactive['Sneak Attack'] and not buffactive['Trick Attack'] and sets.Buff['Sneak Attack'] then
            equip_set(sets.Buff['Sneak Attack'])
        end
        if buffactive['Trick Attack'] and sets.Buff['Trick Attack'] then
            equip_set(sets.Buff['Trick Attack'])
        end
    end
end


function aftercast(spell)
    if player.status == 'Engaged' then
        equip_set(get_current_set())
    else
        equip_set(sets.Idle)
    end
end

function status_change(new,old)
    if T{'Idle','Resting'}:contains(new) then
        equip_set(sets.Idle)
    elseif new == 'Engaged' then
        equip_set(get_current_set())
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
            equip_set(sets.DT)
        else
            windower.add_to_chat(8, 'GearSwap: DT UNLOCKED -- returning to ' .. TP_mode)
            equip_set(get_current_set())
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
        equip_set(get_current_set())
    elseif command == 'CAPES' then
        -- v1.06: look for the TP cape again and show both
        Cape_TP = tp_cape()
        windower.add_to_chat(8, 'GearSwap: WS cape = ' .. table.concat(Cape_WS.augments, ', '))
        windower.add_to_chat(8, 'GearSwap: ' .. tostring(TP_cape_note))
        local cape_sets = {sets.Idle, sets.DT, sets.TP.Normal, sets.TP.Defense, sets.TP.Acc, sets.WS['Exenterator']}
        for _, st in ipairs(cape_sets) do if st then st.back = Cape_TP end end
        if player.status == 'Engaged' then equip_set(get_current_set()) else equip_set(sets.Idle) end
    elseif command == 'TH' then
        -- Treasure Hunter gear on/off in the engaged set
        TH_on = not TH_on
        windower.add_to_chat(8, 'GearSwap: Treasure Hunter ' .. (TH_on and 'ON' or 'OFF'))
        if player.status == 'Engaged' then equip_set(get_current_set()) end
    elseif command == 'WEAPON' then
        -- Cycle None -> Tauret -> Trial -> Naegling. None leaves main/sub alone.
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
            equip_set(sets.Charm)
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
            equip_set(sets.Doom)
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
                    equip_set(sets.Charm)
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
            equip_set(sets.Doom)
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
                equip_set(sets.Charm)
                for slot,_ in pairs(sets.Charm) do disable(slot) end
            end
        end
    end
end


-- HP check is handled inside get_current_set(), which is called by aftercast and
-- status_change. With autoattack firing WSs and JAs constantly, aftercast triggers
-- frequently enough to catch HP threshold crossings without any packet hooks.
