include('organizer-lib')

--[[
============================================================
MYTHRANDIIR_SAM GearSwap file v1.15
v1.00 First SAM file for Mythrandiir, built on the same layout as
      Shadowhammer_THF.lua v1.00 (same commands: gs c TP / DT / charm /
      doom / unlock / weapon / th). Sets from a scan of Mythrandiir's
      gear (findAll, 2026-11-26). SAM notes:
        gs c weapon -- cycle weapon sets: None (default, never touches
                       main/sub) -> Hachimonji -> Lance (Kaja Lance) ->
                       Trial (Torigashira, Tachi: Fudo)
        gs c th     -- Treasure Hunter (Per. Lucky Egg) on/off when engaged
      TP sets lean on Store TP: Hachimonji turns Store TP into multi-hits
      on auto-attacks, so STP is worth even more than usual.
      WS sets: STR physical (default: Fudo, Kasha, Shoha, Gekko, Yukikaze,
      Rana, Enpi, Hobaku, Ageha, Impulse Drive, Stardiver...), plus a
      magical set (Jinpu, Koki, Kagero, Goten). Reive Mark up at a WS ->
      Ygnas's Resolve +1 (WSD+25% in Reives). Sekkanoki up at a WS ->
      Kasuga Kote +1. JA sets: Meditate, Warding Circle.
      No SAM back piece is owned yet (no Smertrios's Mantle), so no set
      touches the back slot.
      Added the NEXT GEAR TO GET section (upgrade roadmap, easiest first).
v1.01 Slot-by-slot BiS check against all of Myth's SAM gear, after the first
      session showed 0 melee/WS misses (accuracy to spare):
        - Ammo: Oshasha's Treatise (Acc+5 Atk+5 WSD+3) now in every set,
          replacing Jukukik Feather (DEX+4 Acc+4); no ammo swap on WS.
        - TP/DT right ear: Ethereal Earring (Atk+5) replaces Thunder Pearl.
      Checked and kept: Wakido Haidate +4 over Kasuga Haidate +1 in TP (same
      STP+9, plus Acc+59 Atk+45). The TP set already has 29% gear haste
      (cap 25%), so more haste does nothing. Everything else is already the
      best owned piece. Hiza. Haramaki +2 / Hizamaru Kote +2 (storage slip)
      would add ~Atk+25 each to WS but cost the Wakido set bonus; not used.
v1.02 New gear: Kas. Sune-Ate +1 (in-game name of Kasuga Sune-Ate +1).
      Not a replacement for Wakido Sune. +4 in TP or WS: Wakido has
      Acc+66/Atk+43 vs Acc+21/Atk+21, more STR/DEX, and keeps the Wakido set
      bonus. Used only for Sengikori ("Sengikori" effect +11%: skillchain
      damage on the opening WS, magic burst damage on the closing WS):
        - sets.JA.Sengikori  -> worn when the ability is used
        - sets.Buff.Sengikori -> worn on the WS while Sengikori is up
      (covers both, since it isn't documented which moment counts)
v1.03 New gear (findAll 2026-12-01): Kasuga Domaru +2, Kasuga Haidate +2,
      Moonshade Earring, Flame / Snow / Shadow Belt.
        - Kasuga Domaru +2 (STP+13 Zanshin+14 DT-13 Atk+64): TP Normal,
          Defense, DT, Idle and the WS sets (Atk+64 beats Wakido's STR+3;
          accuracy is surplus). TP Acc keeps full Wakido.
        - Kasuga Haidate +2 (STP+10 DT-10 STR+48 Atk+53): TP, DT, Idle.
          WS keeps Wakido Haidate +4 (WSD+12).
        - TP Normal now carries DT-23 on its own; Defense adds collar + Murky
          for DT-38. The DT set is DT-38 (was DT-23).
        - Moonshade Earring (TP Bonus +250) in the WS sets (right ear).
          Rana keeps Ethereal (TP only changes Rana's accuracy).
        - Elemental belts by skillchain property (Fotia-style latent):
          Snow (Induration/Distortion): Fudo, Gekko, Yukikaze
          Shadow (Compression/Gravitation/Darkness): Kasha, Shoha, Rana,
            Impulse Drive, Stardiver
          Flame (Liquefaction/Fusion): Kagero
          Others keep Ioskeha Belt.
v1.04 New gear: Fotia Belt. Same fTP bonus as the old Snow / Shadow / Flame
      belts, but it triggers on any WS with a skillchain property (every SAM
      WS), and it also adds WS accuracy. Now the waist in every WS set
      (base sets.WS); the per-WS elemental belt picks are removed. Jinpu,
      Koki, Goten, Ageha and Hobaku now get the bonus too. The three
      elemental belts are no longer used.
v1.05 New gear: Kasuga Kote +2 (WSD+8 Acc/Atk+52 STR+19 DEX+42, Sekkanoki).
        - WS sets: hands = Kasuga Kote +2 (was Wakido Kote +4: STR+24, no
          Attack, no WSD). WSD+8 and Atk+52 beat Wakido's 5 extra STR.
        - Sekkanoki overlay -> Kasuga Kote +2 (same Sekkanoki bonus as +1).
        - TP keeps Wakido Kote +4 (Store TP+7; the Kote +2 has none).
          DT / Idle / TP Acc unchanged. Kasuga Kote +1 is no longer used.
v1.06 New gear: Fotia Gorget (same latent as Fotia Belt: fTP+25/256 and WS
      accuracy on any WS with a skillchain property; stacks with the belt).
      A flat fTP bonus is worth most on low-fTP / multi-hit WSs:
        - Default WS neck = Fotia Gorget: Kasha (fTP 1.56 at 1000 TP), Shoha
          (1.375, 2 hits), Gekko, Yukikaze, Rana, Impulse Drive, Stardiver,
          Ageha, Hobaku.
        - Tachi: Fudo keeps Rep. Plat. Medal (fTP 3.75 at 1000 TP, so Fotia
          adds only ~2.6%; STR+10 Atk+30 is worth more).
        - Magical WSs keep Sibyl Scarf (MAB+10).
        - Reive Mark overlay (Ygnas's Resolve +1, WSD+25%) still wins in Reives.
v1.07 New gear: Kas. Sune-Ate +2 (Acc+50 Atk+60 STR+26 DEX+29, Physical
      damage limit+7%, Conserve TP+12, Sengikori+12).
        - Physical WS sets: feet = Kas. Sune-Ate +2 (was Wakido Sune. +4:
          Atk+43, no PDL). +17 Atk and PDL+7% beat Wakido's +16 Acc; Myth's
          accuracy is surplus. Sengikori+12 is now on every physical WS.
        - TP Normal / Defense: feet = Kas. Sune-Ate +2 (Atk+17, PDL+7% also
          lifts auto-attack damage, 4th Kasuga piece). Gives up Wakido's
          Acc+16 / Zanshin+5 / Hasso+2; TP Acc mode keeps Wakido Sune. +4.
        - Magical WSs and Ageha / Hobaku keep Wakido Sune. +4 (magic
          accuracy +66 vs +50; PDL and Attack do nothing for them).
        - Sengikori JA set and WS overlay -> Kas. Sune-Ate +2.
        - DT / Idle keep Wakido Sune. +4 (more HP / evasion; neither has DT).
          Kas. Sune-Ate +1 is no longer used.
v1.08 New gear: Kasuga Kabuto +2 (STP+11 DT-9 Acc/Atk+51 STR+31) - the last
      Kasuga +2 piece - and Chirich Ring +1 x2 (Acc+10 STP+6 Regen+2 each).
        - TP Normal: head Kasuga Kabuto +2 (was +1: STP+10, no Acc/Atk/DT);
          rings Chirich Ring +1 x2 (were Hizamaru Ring + Rajas Ring, STP+5
          each). Store TP 56 -> 59, Acc +29, and DT-32 built in (was DT-23).
        - TP Defense: DT-47 (adds Elite Royal Collar + Murky Ring).
        - DT set: head Kasuga Kabuto +2, right ring Chirich Ring +1:
          DT-47 (was DT-38), plus Regen+2.
        - WS head stays Wakido Kabuto +4 (STR+37 vs +31; Atk is only 5 lower).
        - Idle head stays Wakido Kabuto +4 (Regain+4 builds TP between pulls).
        - No longer used: Kasuga Kabuto +1, Hizamaru Ring, Rajas Ring.
v1.09 New gear: Kasuga Earring +1 (right ear only; STP+8, Skillchain Bonus+6, augments
      Acc+11 M.Acc+11 WSD+2%) and Smertrios's Mantle x2 (Ambuscade). Both capes share a
      name, so they are named with their exact augments (Capes.TP / Capes.WS below).
        - TP sets (Normal / Defense / Acc): right ear Kasuga Earring +1 (was Ethereal,
          Atk+5); back = TP cape (DEX+20 Acc/Atk+20 Acc+10 STP+10 PDT-10).
          Store TP 59 -> 77 (+8 ear, +10 cape).
        - WS sets: back = WS cape (STR+29 Acc/Atk+20 WSD+10% PDT-10); right ear Kasuga
          Earring +1 (WSD+2%, Skillchain Bonus+6) and Moonshade moved to the left ear
          (Flame Pearl out). Rana: left ear Ethereal (TP only changes Rana's accuracy).
        - DT and Idle: back = TP cape (PDT-10). DT set is now DT-47 + PDT-10.
        - No longer used: Flame Pearl.
v1.10 Fickblix's Ring and Danzo Sune-Ate (2026-12-19).
        * Fickblix's Ring ("Double Attack"+10, Subtle Blow+10; pet lines don't
          count): TP Normal right ring, was the second Chirich Ring +1.
          WS sets keep Karieyh +1 / Ifrit Ring (STR+8).
        * Danzo Sune-Ate (Movement speed +12%, SAM/NIN): Idle feet, was Wakido
          Sune. +4, so Myth walks faster between fights.
v1.11 Ephramad's Ring chosen instead of Fickblix's Ring (VR 11-2 pick:
      STR/DEX/AGI+10, Acc/Atk+20, Physical damage limit+10%) and Plat. Mog.
      Belt (VR 11-1: HP+10%, Magic Evasion+15, DT-3%).
        * Ephramad's Ring: WS right ring (was Ifrit Ring, STR+8) -- every WS
          set built on sets.WS gets it (Rana / Stardiver keep Ifrit on the left).
        * TP Normal right ring back to Chirich Ring +1 (STP+6, the SAM TP set's
          focus); Fickblix's Ring gone.
        * Plat. Mog. Belt: Idle, DT and TP Defense waist (was Ioskeha Belt).

v1.12 Earrings / rings kept on one side in every set (no item moves between slots):
        * Idle: Steelflash -> left ear, Infused -> right; Karieyh +1 -> left ring, Murky -> right.
        * DT: Ethereal -> left ear (it's left in Rana); right ear = Kasuga Earring +1
          (was Steelflash; Steelflash had to go - it's left in the TP sets). No DT change.
          Chirich +1 -> left ring, Murky -> right.
        * Murky is now right in Idle / DT / TP.Defense; Karieyh +1 left in Idle and WS.
      Rule (Mark, 2026-12-19): an earring / ring never moves between the left and right slot
      across sets (GearSwap can skip it as 'already worn' and leave a slot empty).
v1.13 gs c weapon "Lance" mode: Shining One (Myth upgraded Kaja Lance into it; Kaja Lance is no
      longer in his gear log 2026-12-19, so the old mode equipped nothing). SAM can wear Shining
      One (WAR/PLD/SAM/DRG); Impulse Drive +40% carries over. Checked against Myth's findAll gear
      log: Danzo Sune-Ate (Idle feet) and Ephramad's Ring (WS right ring) are in place.
v1.14 Check against Myth's findAll gear log saved 2026-12-22 (stats from BG Wiki).
        * New gear: Thrud Earring (STR+10 WSD+3). Left ear on Tachi: Rana (was Ethereal,
          Atk+5), and on any WS at 2900+ TP, where Moonshade's TP Bonus is wasted.
        * Impulse Drive: neck Rep. Plat. Medal (STR+10 Atk+30), was Fotia Gorget. If attack
          is capped (full party buffs) Fotia is about even or better.
        * TP Acc: right ring Ephramad's Ring (Acc+20 DEX+10), was the second Chirich (Acc+10).
        * WS / JA gear is now also put on in precast (was midcast only), so it is always on
          before the action packet goes out.
v1.15 Check against Myth's findAll gear log saved 2026-12-24.
        * New use for Cornelia's Belt (STR+10): waist on Tachi: Fudo and Impulse Drive at
          2900+ TP, where their fTP is so high that Fotia Belt adds under 2%. Below that
          Fotia Belt stays. Same rule as the DRG file's Impulse Drive.
        * Everything else is already the best owned piece; no other set changed.
============================================================



============================================================
ALL GEAR (reference only — not equipped directly, for building
the Sets below). Update this list as gear is upgraded/replaced.
============================================================
main:       Hachimonji (GK, DMG318, STP -> multi-hit, Tachi: Kasha +25%),
            Shining One (polearm, Impulse Drive +40%; upgraded from Kaja Lance),
            Torigashira (GK, Tachi: Fudo -- Magian/unlock weapon)
sub:        Tzacab Grip (Acc/Atk+10 HP+50)
ammo:       Oshasha's Treatise (Acc/Atk+5 WSD+3), Jukukik Feather (DEX+4 Acc+4, spare),
            Per. Lucky Egg (TH+1)

head="Wakido Kabuto +4",       -- Acc+57 Atk+46 STR+37 Haste+7 Regain+4 Meditate+8
head="Kasuga Kabuto +2",       -- STP+11 DT-9 Acc/Atk+51 STR+31 Haste+7
head="Kasuga Kabuto +1",       -- STP+10 Haste+7 (no longer used)

body="Kasuga Domaru +2",       -- STP+13 Zanshin+14 DT-13 Acc+54 Atk+64 STR+38
body="Wakido Domaru +4",       -- STP+9 DT-8 Acc+67 STR+41

hands="Wakido Kote +4",        -- STP+7 DEX+45 Acc+58 Hasso+4
hands="Kasuga Kote +2",        -- WSD+8 Acc/Atk+52 STR+19 DEX+42, Sekkanoki TP bonus
hands="Kasuga Kote +1",        -- Sekkanoki: TP bonus +100% (no longer used)

legs="Wakido Haidate +4",      -- WSD+12 STP+9 STR+44 Acc+59 Atk+45 Haste+5
legs="Kasuga Haidate +2",      -- STP+10 DT-10 STR+48 Acc/Atk+53 Haste+5

feet="Wakido Sune. +4",        -- Acc+66 Atk+43 DEX+33 Zanshin+5 Hasso+2
feet="Kas. Sune-Ate +2",       -- Acc+50 Atk+60 STR+26 PDL+7% Conserve TP+12 Sengikori+12
feet="Kas. Sune-Ate +1",       -- Sengikori+11 (no longer used)

neck="Ocachi Gorget",          -- STP+5
neck="Portus Collar",          -- DA+3 Acc+3
neck="Fotia Gorget",           -- WS latent: fTP+25/256 + WS accuracy (most WSs)
neck="Rep. Plat. Medal",       -- STR+10 Attack+30 (Tachi: Fudo)
neck="Ygnas's Resolve +1",     -- WSD+25% (Reives only)
neck="Sibyl Scarf",            -- MAB+10 INT+10
neck="Elite Royal Collar",     -- DT-5

waist="Ioskeha Belt",          -- Haste+7 DA+8 Acc+12
waist="Fotia Belt",            -- WS latent: fTP+25/256 and accuracy on any WS with a SC property
waist="Cornelia's Belt",       -- STR+10 Haste+10 (Fudo / Impulse Drive at 2900+ TP)

xxx_ear="Thrud Earring" (STR+10 VIT+10 WSD+3), "Moonshade Earring" (TP Bonus +250), "Steelflash Earring" (Acc+8 STP+1), "Thunder Pearl" (DEX+3),
        "Flame Pearl" (STR+3), "Ethereal Earring" (Atk+5), "Infused Earring" (Regen+1)

xxx_ring="Chirich Ring +1" x2 (STP+6 Acc+10 Regen+2),
         "Hizamaru Ring" (STP+5 Acc+6, no longer used), "Rajas Ring" (STP+5, no longer used),
         "Karieyh Ring +1" (WSD+4 Regain+5), "Ifrit Ring" (STR+8), "Ramuh Ring" (DEX+8),
         "Murky Ring" (DT-10), "Warp Ring"

back="Smertrios's Mantle" (TP)  -- DEX+20 Acc/Atk+20 Acc+10 STP+10 PDT-10
back="Smertrios's Mantle" (WS)  -- STR+29 Acc/Atk+20 WSD+10% PDT-10
right_ear="Kasuga Earring +1"   -- STP+8 Skillchain Bonus+6 Acc+11 M.Acc+11 WSD+2% (right ear only)

============================================================
NEXT GEAR TO GET (easiest -> hardest)
============================================================
 1. [DONE v1.03] Moonshade Earring -- TP Bonus +250 in every WS set.
 2. [DONE v1.04 belt, v1.06 gorget] Fotia Gorget + Fotia Belt   -- Auction House. fTP carries to every hit:
                                   neck/waist for Rana / Stardiver / Gekko.
 3. [DONE v1.09] Smertrios's Mantle x2 -- Ambuscade capes:
                                   TP: DEX+20 Acc/Atk+20 Acc+10 "Store TP"+10 PDT-10
                                   WS: STR+20 Acc/Atk+20 STR+10 WSD+10% PDT-10
 4. [Chirich +1 x2 done v1.08] Rings: Chirich Ring +1 x2 (STP/Acc, TP set), Defending Ring (DT-10),
    Epaminondas's Ring (WSD+5, replaces Ifrit Ring in sets.WS)
 5. [Kasuga Earring +1 done v1.09] Earrings: Dedition / Telos (STP), Thrud Earring (STR WSD),
    Schere Earring (Odyssey, DA/STR) -- replace the Pearls and Steelflash
 6. Nyame set (Odyssey Sheol Gaol, 5 pcs) -- top WS armour for single-hit
    STR WSs plus DT-7 each; becomes sets.WS and most of sets.DT
 7. Mpaca's set (Odyssey) -- STP/DT TP set and multi-hit WS pieces
 8. Samurai's Nodowa +1/+2 (JSE neck) -- STP/DA/STR; replaces Ocachi +
    Rep. Plat. Medal
 9. Sakonji relic armour -> +3/+4 (Meikyo Shisui feet, Third Eye, WSD head)
10. [All five Kasuga +2 done v1.08; next is +3] Kasuga +1 -> +2/+3 (Empyrean reforge, Ra'Kaz. currency)
11. Main weapon: Dojikiri Yasutsuna (Aeonic) or Masamune (Empyrean, permanent
    Tachi: Fudo) -- hardest, but the largest single gain over Hachimonji

============================================================
--]]

function get_sets()

    -- Ambuscade capes: same name, told apart by their augments (copied from //gs export)
    Capes = {}
    Capes.TP = { name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Phys. dmg. taken-10%',}}
    Capes.WS = { name="Smertrios's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+9','Weapon skill damage +10%','Phys. dmg. taken-10%',}}
    Kasuga_Ear = { name="Kasuga Earring +1", augments={'System: 1 ID: 1676 Val: 0','Accuracy+11','Mag. Acc.+11','Weapon skill damage +2%',}}

    -- Weapon sets. 'None' never touches main/sub (default): AutoAttack's weapon
    -- swaps and Magian trial weapons stay as you set them. gs c weapon cycles them.
    Weapon_modes = {'None', 'Hachimonji', 'Lance', 'Trial'}
    Weapon_mode = 'None'
    sets.Weapons = {}
    sets.Weapons.Hachimonji = {main="Hachimonji",  sub="Tzacab Grip"}
    sets.Weapons.Lance      = {main="Shining One", sub="Tzacab Grip"}   -- was Kaja Lance (upgraded)
    sets.Weapons.Trial      = {main="Torigashira", sub="Tzacab Grip"}

    sets.Idle = {
        ammo="Oshasha's Treatise",
        head="Wakido Kabuto +4",       -- Regain+4
        body="Kasuga Domaru +2",       -- DT-13
        hands="Wakido Kote +4",
        legs="Kasuga Haidate +2",      -- DT-10
        feet="Danzo Sune-Ate", -- Movement speed +12% (v1.10; was Wakido Sune. +4)
        neck="Elite Royal Collar",     -- DT-5
        waist="Plat. Mog. Belt", -- DT-3% HP+10% MEva+15 (v1.11)
        left_ear="Steelflash Earring",
        right_ear="Infused Earring",   -- Regen+1
        left_ring="Karieyh Ring +1",   -- Regain+5
        right_ring="Murky Ring",       -- DT-10
        back=Capes.TP,                 -- PDT-10
    }

    -- Job Ability Sets
    sets.JA = {}
    sets.JA.Meditate         = {head="Wakido Kabuto +4"}   -- Meditate duration +8
    sets.JA['Warding Circle'] = {head="Wakido Kabuto +4"}  -- Warding Circle+1
    sets.JA.Sengikori        = {feet="Kas. Sune-Ate +2"}   -- Sengikori effect +12%

    -- Worn on the WS when the buff is up (overlays the WS set)
    sets.Buff = {}
    sets.Buff['Sekkanoki']  = {hands="Kasuga Kote +2"}       -- TP bonus from remaining TP
    sets.Buff['Reive Mark'] = {neck="Ygnas's Resolve +1"}    -- WSD+25% inside Reives
    sets.Buff['Sengikori']  = {feet="Kas. Sune-Ate +2"}      -- skillchain / MB damage +12%

    -- Treasure Hunter (gs c th): laid over the engaged set while on
    TH_on = false
    sets.TH = {
        ammo="Per. Lucky Egg",
    }

    -- Status Sets
    -- Doom set equips/locks automatically when Doomed. Manual toggle: gs c doom
    -- (no Doom gear owned yet -- add Nicander's Necklace / Gishdubar Sash /
    --  Saida Rings here; the party Cursna call still goes out)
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
    sets.DT = {
        ammo="Oshasha's Treatise",
        head="Kasuga Kabuto +2",       -- DT-9
        body="Kasuga Domaru +2",       -- DT-13
        hands="Wakido Kote +4",
        legs="Kasuga Haidate +2",      -- DT-10
        feet="Wakido Sune. +4",
        neck="Elite Royal Collar",     -- DT-5
        waist="Plat. Mog. Belt", -- DT-3% HP+10% MEva+15 (v1.11)
        left_ear="Ethereal Earring",
        right_ear=Kasuga_Ear,          -- (was Steelflash / Ethereal; no DT on any of them)
        left_ring="Chirich Ring +1",   -- Regen+2
        right_ring="Murky Ring",       -- DT-10 (set total DT-47, plus PDT-10 from the cape)
        back=Capes.TP,                 -- PDT-10
    }

    -- Fast Casting set (none owned)
    sets.FC = {
    }

    -- TP building Sets
    sets.TP = {}
    TP_mode = 'Normal'

    -- Normal: max Store TP (STP+77; Hachimonji converts STP to multi-hits). DT-32 + PDT-10 built in.
    sets.TP.Normal = {
        ammo="Oshasha's Treatise",
        head="Kasuga Kabuto +2",       -- STP+11 DT-9
        body="Kasuga Domaru +2",       -- STP+13 Zanshin+14 DT-13
        hands="Wakido Kote +4",        -- STP+7
        legs="Kasuga Haidate +2",      -- STP+10 DT-10
        feet="Kas. Sune-Ate +2",       -- Atk+60 PDL+7%
        neck="Ocachi Gorget",          -- STP+5
        waist="Ioskeha Belt",          -- DA+8 Haste+7
        left_ear="Steelflash Earring", -- STP+1 Acc+8
        right_ear=Kasuga_Ear,          -- STP+8 Acc+11
        left_ring="Chirich Ring +1",   -- STP+6 Acc+10
        right_ring="Chirich Ring +1", -- STP+6 Acc+10 (v1.11; Fickblix's Ring not taken)
        back=Capes.TP,                 -- STP+10 DEX+20 Acc/Atk+20 PDT-10
    }
    sets.TP.Defense = set_combine(sets.TP.Normal, {
        neck="Elite Royal Collar",     -- DT-5 (total DT-47)
        waist="Plat. Mog. Belt",       -- DT-3% HP+10% (v1.11)
        right_ring="Murky Ring",       -- DT-10
    })
    -- Acc: full Wakido +4 (5-piece accuracy set bonus)
    sets.TP.Acc = set_combine(sets.TP.Normal, {
        head="Wakido Kabuto +4",
        body="Wakido Domaru +4",
        legs="Wakido Haidate +4",
        feet="Wakido Sune. +4",
        neck="Portus Collar",
        right_ring="Ephramad's Ring",  -- Acc/Atk+20 STR/DEX+10 (v1.14)
    })

    -- Weapon Skill Sets, first one is the default if not specified below
    -- (default = STR physical: almost every SAM GK and polearm WS)
    sets.WS = {
        ammo="Oshasha's Treatise",     -- WSD+3
        head="Wakido Kabuto +4",       -- STR+37 Atk+46
        body="Kasuga Domaru +2",       -- Atk+64 STR+38 GK skill+16
        hands="Kasuga Kote +2",        -- WSD+8 Atk+52
        legs="Wakido Haidate +4",      -- WSD+12 STR+44 Atk+45
        feet="Kas. Sune-Ate +2",       -- Atk+60 PDL+7% Sengikori+12
        neck="Fotia Gorget",           -- fTP+25/256, WS accuracy
        waist="Fotia Belt",            -- fTP+25/256, WS accuracy (every SAM WS)
        left_ear="Moonshade Earring",  -- TP Bonus +250
        right_ear=Kasuga_Ear,          -- WSD+2% Skillchain Bonus+6
        left_ring="Karieyh Ring +1",   -- WSD+4 WS Acc+10
        right_ring="Ephramad's Ring", -- STR/DEX/AGI+10 Acc/Atk+20 PDL+10% (v1.11)
        back=Capes.WS,                 -- STR+29 WSD+10%
    }

    -- Single-hit STR WSs (WSD matters most): use the default set
    -- Fudo: high fTP (3.75 at 1000 TP) -> STR/Attack neck beats Fotia's flat fTP bonus
    sets.WS["Tachi: Fudo"]     = set_combine(sets.WS, {neck="Rep. Plat. Medal"})
    sets.WS["Tachi: Kasha"]    = set_combine(sets.WS, {})
    sets.WS["Tachi: Shoha"]    = set_combine(sets.WS, {})
    sets.WS["Tachi: Gekko"]    = set_combine(sets.WS, {})
    sets.WS["Tachi: Yukikaze"] = set_combine(sets.WS, {})
    sets.WS["Impulse Drive"]   = set_combine(sets.WS, {neck="Rep. Plat. Medal"})   -- STR 100% (v1.14)

    -- Multi-hit STR WSs (Rana 3 hits, Stardiver 4 hits): WSD only on the first
    -- hit, so trade the Karieyh for STR. Rana: TP only changes accuracy -> Thrud over Moonshade.
    sets.WS["Tachi: Rana"] = set_combine(sets.WS, {left_ring="Ifrit Ring", left_ear="Thrud Earring"})
    sets.WS["Stardiver"]   = set_combine(sets.WS, {left_ring="Ifrit Ring"})

    -- Ageha / Hobaku: landing the effect matters (magic accuracy) -> Wakido already has it
    sets.WS["Tachi: Ageha"]  = set_combine(sets.WS, {feet="Wakido Sune. +4"})   -- magic acc+66
    sets.WS["Tachi: Hobaku"] = set_combine(sets.WS, {feet="Wakido Sune. +4"})

    -- Magical WSs (Jinpu / Koki / Kagero / Goten): magic attack bonus
    sets.WS.Magic = set_combine(sets.WS, {
        neck="Sibyl Scarf",            -- MAB+10
        feet="Wakido Sune. +4",        -- magic acc+66 (PDL/Attack don't help magic WSs)
    })
    sets.WS["Tachi: Jinpu"]  = sets.WS.Magic
    sets.WS["Tachi: Koki"]   = sets.WS.Magic
    sets.WS["Tachi: Kagero"] = sets.WS.Magic
    sets.WS["Tachi: Goten"]  = sets.WS.Magic

    -- At 2900+ TP Moonshade's TP Bonus runs past the 3000 cap: swap to STR / WSD (v1.14).
    -- Laid over the WS set by equip_action_gear().
    WS_full_TP = 2900
    sets.FullTP = {left_ear="Thrud Earring"}
    -- Fudo / Impulse Drive: high fTP at full TP, so STR beats Fotia Belt too (v1.15)
    sets.FullTP_STR = {left_ear="Thrud Earring", waist="Cornelia's Belt"}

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
            local high_ftp = spell.english == 'Tachi: Fudo' or spell.english == 'Impulse Drive'
            equip(high_ftp and sets.FullTP_STR or sets.FullTP)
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
        -- Cycle None -> Hachimonji -> Lance -> Trial. None leaves main/sub alone.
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
