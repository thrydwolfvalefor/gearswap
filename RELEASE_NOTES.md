# GearSwap job files — release notes

The complete GearSwap addon (core v0.940, including my changes) plus job files
for Shadowhammer and Mythrandiir. Nothing else needs to be installed first.

Install: unzip into `Windower/addons/` (the zip holds a `GearSwap/` folder;
let it overwrite an existing GearSwap). Then `//lua load gearswap`, or add
`lua load gearswap` to `Windower/scripts/init.txt` so it loads every login. GearSwap picks a file by name
(`<Character>_<JOB>.lua`), so rename a file to your own character name to use it.

Shared commands in every file:
`gs c TP` (cycle Normal / Defense / Acc), `gs c DT` (DT lock),
`gs c charm`, `gs c doom`, `gs c unlock`, plus `gs c weapon` and `gs c th`
in the THF and SAM files.
HP at or below 50% switches to the DT set automatically.

Each job file keeps its own version history in its header block.

---

## v1.0.33
Mythrandiir: new MNK file, and SAM / DRG checked against his 2026-12-24 gear log. Not yet tested in game.

| File | Version | Notes |
|---|---|---|
| data/Mythrandiir_MNK.lua | v1.00 | **New.** TP: Malignance hands / legs / feet with Anchor. Crown +4 and Anch. Cyclas +4. WS: Anchorite +4 with Fotia Gorget + Belt; own sets for Asuran Fists and Shijin Spiral. Footwork puts on Anch. Gaiters +4, Boost puts on Ask Sash. `gs c weapon`: None / Karambit / Dragon Fangs. Same commands as the other files. |
| data/Mythrandiir_SAM.lua | v1.15 | Cornelia's Belt on Tachi: Fudo and Impulse Drive at 2900+ TP (was Fotia Belt). |
| gearswap.lua | 1.0.33 | Version = release number. |

Mythrandiir_DRG v1.04 needed no changes. No earring or ring changes sides in any set.
## v1.0.32
Mythrandiir DRG and SAM checked against his 2026-12-22 gear log. Not yet tested in game.

| File | Version | Notes |
|---|---|---|
| data/Mythrandiir_DRG.lua | v1.04 | **Impulse Drive / Sonic Thrust neck: Rep. Plat. Medal (was Fotia Gorget).** New gear: Thrud Earring (Penta Thrust, and any WS at 2900+ TP), Cornelia's Belt (Impulse Drive at 2900+ TP). Penta Thrust left ring: Ifrit. TP Acc: Dragoon's Collar and Ephramad's Ring. Call Wyvern: Dragoon's Collar (Wyvern Lv+1). WS / JA gear now also goes on in precast. |
| data/Mythrandiir_SAM.lua | v1.14 | Thrud Earring on Tachi: Rana (was Ethereal) and on any WS at 2900+ TP. Impulse Drive neck: Rep. Plat. Medal (was Fotia Gorget). TP Acc right ring: Ephramad's Ring. WS / JA gear now also goes on in precast. |
| gearswap.lua | 1.0.32 | Version = release number. |

No earring or ring changes sides in any set. Other job files unchanged.
## v1.0.31
Shadow's Skulker's +2 set is complete (2026-12-21 gear log).

| File | Version | Notes |
|---|---|---|
| data/Shadowhammer_THF.lua | v1.13 | Skulk. Culottes +2 and Skulk. Poulaines +2 replace the +1s (which are gone, so Despoil and the TH set were equipping nothing in legs/feet). Despoil: Culottes +2 + Poulaines +2. TH set feet: Poulaines +2 (TH+4). Idle / DT legs: Culottes +2 (DT-12, was Mummu Kecks +2). TP Defense: Skulker's Bonnet +2, Culottes +2, Poulaines +2. TP Normal and WS sets unchanged. |
| data/Shadowhammer_WAR.lua | v1.13 | New Warrior's Charge JA set: Agoge Cuisses +4 (Enhances "Warrior's Charge"). No other changes. |
| gearswap.lua | 1.0.31 | Version = release number. |

No earring or ring changes sides in any set.

## v1.0.30
| File | Version | Notes |
|---|---|---|
| data/Mythrandiir_SAM.lua | v1.13 | gs c weapon "Lance" mode now equips Shining One (Kaja Lance was upgraded into it, so the old mode equipped nothing). Danzo Sune-Ate (Idle feet) and Ephramad's Ring (WS) confirmed against Myth's gear log. |
| gearswap.lua | 1.0.30 | Version = release number. |

Other job files unchanged. Mythrandiir_DRG v1.03 already has Ephramad's Ring; Danzo Sune-Ate is SAM/NIN only, and Myth owns no movement-speed feet DRG can wear.

## v1.0.29
Rule from now on: an earring or ring never moves between the left and right slot across sets. GearSwap can skip an item it sees as "already worn" in the other slot and leave a slot empty (seen on Scrachee: left ear empty after a Cure). Two copies of the same ring (Chirich +1 x2, Saida x2) are fine.

| File | Version | Notes |
|---|---|---|
| data/Mythrandiir_SAM.lua | v1.12 | Idle: Steelflash left / Infused right, Karieyh +1 left / Murky right. **DT: right ear Kasuga Earring +1 instead of Steelflash** (Ethereal moves left). Chirich left / Murky right. |
| data/Mythrandiir_DRG.lua | v1.03 | Idle / DT: Anastasi left / Infused right, Karieyh +1 or Chirich left / Murky right. Same gear. |
| data/Shadowhammer_WAR.lua | v1.12 | **Idle / DT right ear: Boii Earring +1 instead of Cessance.** |
| data/Shadowhammer_THF.lua | v1.12 | TP.Normal: Brutal left / Cessance right. Same gear. |
| gearswap.lua | 1.0.29 | Version = release number. |

Scracheebrat_RDM v1.01 already follows the rule (v1.0.28).

## v1.0.28
| File | Version | Notes |
|---|---|---|
| data/Scracheebrat_RDM.lua | v1.01 | Fix: left ear came out empty after a Cure (the Cure set moved the Lifestorm Earring to the other ear, and going back to Idle GearSwap skipped it as already worn). Every earring and ring now stays on one side in every set. Sucellos's Cape named with its augments (INT+20, M.Acc/M.Dmg+20). |
| gearswap.lua | 1.0.28 | Version = release number. |

Other job files unchanged.

## v1.0.27
| File | Version | Notes |
|---|---|---|
| data/Scracheebrat_RDM.lua | v1.00 | New: Scrachee's RDM file, same commands as the others (gs c TP / DT / charm / doom / unlock / weapon / th). Fast Cast precast; midcast sets for Enfeebling (MND / INT), Enhancing (duration / skill / Refresh), Cure, nukes and Dark magic; Naegling / Bolelabunga + Diamond Aspis; Savage Blade and magical WS sets. Built around Medada's Ring (VR pick). Idle legs Carmine Cuisses +1 (+18% movement). |
| gearswap.lua | 1.0.27 | Version = release number. |

Other job files unchanged.

## v1.0.26
Ephramad's Ring chosen instead of Fickblix's Ring (Voracious Resurgence 11-2 pick), plus Plat. Mog. Belt (11-1).
| File | Version | Notes |
|---|---|---|
| data/Shadowhammer_THF.lua | v1.11 | Ephramad's Ring right ring in TP Normal / Acc and every WS set (Evisceration, Rudra's Storm, Shark Bite, Savage Blade, Exenterator, Aeolian Edge). Plat. Mog. Belt in Idle / DT / TP Defense. |
| data/Shadowhammer_WAR.lua | v1.11 | Ephramad's Ring right ring in TP.Normal / Acc and every WS set incl. Full Break. Plat. Mog. Belt in Idle / DT (was Audumbla Sash) and TP.Defense. |
| data/Mythrandiir_SAM.lua | v1.11 | Ephramad's Ring WS right ring (was Ifrit Ring); TP Normal back to two Chirich Ring +1. Plat. Mog. Belt in Idle / DT / TP Defense. |
| data/Mythrandiir_DRG.lua | v1.02 | Ephramad's Ring WS right ring (was Ifrit Ring); TP Normal back to two Chirich Ring +1. Plat. Mog. Belt in Idle / DT / TP Defense. |
| gearswap.lua | 1.0.26 | Version = release number. |

## v1.0.25
| File | Version | Notes |
|---|---|---|
| data/Shadowhammer_THF.lua | v1.10 | Fickblix's Ring ("Double Attack"+10, Subtle Blow+10) right ring in TP Normal and the physical WS sets (Evisceration / default, Rudra's Storm, Shark Bite, Savage Blade, Exenterator); was Moonbeam. |
| data/Shadowhammer_WAR.lua | v1.10 | Fickblix's Ring right ring in TP.Normal and WS default / Upheaval / Fell Cleave / Steel Cyclone / Ukko's Fury / King's Justice; was Moonbeam. Full Break, TP.Defense / Acc unchanged. |
| data/Mythrandiir_SAM.lua | v1.10 | Fickblix's Ring right ring in TP Normal (was the second Chirich Ring +1); Danzo Sune-Ate (Movement speed +12%) Idle feet. |
| data/Mythrandiir_DRG.lua | v1.01 | Fickblix's Ring right ring in TP Normal (was the second Chirich Ring +1). |
| gearswap.lua | 1.0.25 | Version = release number. |

## v1.0.24
| File | Version | Notes |
|---|---|---|
| data/Shadowhammer_THF.lua | v1.09 | Skulk. Armlets +2 ("Sneak Attack"+28, DT-10%): Sneak Attack WS hands (was the +1), and Idle / DT / TP Defense hands. TP Normal / Acc, Rudra's Storm and Trick Attack keep Pill. Armlets +4. |
| gearswap.lua | 1.0.24 | Version = release number. |

## v1.0.23
| File | Version | Notes |
|---|---|---|
| data/Shadowhammer_THF.lua | v1.08 | Plunderer's relic augments (from the findAll gear log): Feint -> Plun. Culottes +1, Steal adds Plun. Bonnet +1 (Aura Steal), Perfect Dodge -> Plun. Armlets +2, Assassin's Charge -> Plun. Poulaines +1. |
| gearswap.lua | 1.0.23 | Version = release number. |

## v1.0.22
| File | Version | Notes |
|---|---|---|
| data/Mythrandiir_DRG.lua | v1.00 | New: Myth's DRG file, same commands as his SAM file (gs c TP / DT / charm / doom / unlock / weapon / th). Full Vishap +3/+4 TP set, Impulse Drive / Stardiver WS sets, Jump / Spirit Link / Ancient Circle / Call Wyvern sets, upgrade roadmap in the header. |
| gearswap.lua | 1.0.22 | Version = release number. |

Other job files unchanged (Mythrandiir_SAM v1.09, Shadowhammer_WAR v1.09, Shadowhammer_THF v1.07).

## v1.0.21
| File | Version | Notes |
|---|---|---|
| data/Shadowhammer_THF.lua | v1.07 | Skulker's Vest +2 (WSD+8%, Acc/Atk+54): body for Rudra's Storm, Shark Bite, Savage Blade and Aeolian Edge (was Pill. Vest +4), and Conspirator (was the Vest +1, no longer owned). TP / idle / DT keep Pill. Vest +4; Evisceration / Exenterator keep Mummu Jacket +2. |
| gearswap.lua | 1.0.21 | Version = release number. |

## v1.0.20
| File | Version | Notes |
|---|---|---|
| data/Shadowhammer_THF.lua | v1.06 | Both Toutatis's Capes named by augments. WS cape = DEX+20 / Acc+20 Atk+20 / DEX+10 / WSD+10% / PDT-10% (from //gs export). TP cape = the other one, found by its augments when the file loads (or by wardrobe if it has none); chat says which. Fixes the WS cape staying on for TP / idle / DT after a weapon skill. `gs c capes` shows both. |
| gearswap.lua | 1.0.20 | Version = release number. |

## v1.0.19
| File | Version | Notes |
|---|---|---|
| data/Mythrandiir_SAM.lua | v1.09 | Kasuga Earring +1 (right ear: TP sets and WS sets; Moonshade moves to the left ear in WS) and both Smertrios's Mantles: TP cape (STP+10) in TP / DT / Idle, WS cape (STR+29, WSD+10%) in every WS set. Capes are named by their augments. |
| data/Shadowhammer_WAR.lua | v1.09 | Boii Calligae +2: Retaliation, DT and TP.Defense feet. |
| data/Shadowhammer_THF.lua | v1.05 | Second Toutatis's Cape (WS cape) and Skulker's Bonnet +2 (TP head, Accomplice, Collaborator). |
| gearswap.lua | 1.0.19 | Version = release number. |

## v1.0.18
One version number everywhere: the version Windower's console shows when GearSwap loads ("Addon: GearSwap (author: Byrth, version: ...)") is now the release number, the same one used here and by `//gs update`. Earlier releases still showed Byrth's original 0.940.

- gearswap.lua: `_addon.version = '1.0.18'` (comment notes it is based on Byrth's GearSwap 0.940). Every release sets it.
- gs_update.lua 1.4.0: `//gs update` refuses a downloaded gearswap.lua that doesn't carry the release number (also catches GitHub's few-minute cache right after a release). Going back to releases before 1.0.18 still works.

| File | Version | Notes |
|---|---|---|
| gearswap.lua | 1.0.18 | Version = release number |
| gs_update.lua | 1.4.0 | Checks gearswap.lua's version |
| data/Mythrandiir_SAM.lua | v1.08 | Unchanged. |
| data/Shadowhammer_WAR.lua | v1.08 | Unchanged. |
| data/Shadowhammer_THF.lua | v1.04 | Unchanged. |

## v1.0.17
`//gs update` only updates GearSwap now: the findAll copy into `data/export_findall` is removed too (part of the dropped findAll sharing idea).

- `//gs update` installs the newest release from GitHub and reloads GearSwap: `check`, `force`, `previous`, `<version>`, `list`.
- `data/export_findall` (if you have one), `data/backups`, `data/export` and `releases` are never touched.

| File | Version | Notes |
|---|---|---|
| gs_update.lua | 1.3.0 | findAll copy removed; release update only |
| data/Mythrandiir_SAM.lua | v1.08 | Unchanged. |
| data/Shadowhammer_WAR.lua | v1.08 | Unchanged. |
| data/Shadowhammer_THF.lua | v1.04 | Unchanged. |

## v1.0.16
The GitHub upload / download of findAll data (added in v1.0.15) is removed - it was too complicated.

- `//gs update` installs the newest release from GitHub and reloads GearSwap (check / force / previous / <version> / list, as in v1.0.14).
- Before that it still copies the logged-in character's findAll data (Shadowhammer, Mythrandiir, Scracheebrat, Vayne) into `data/export_findall/` on this PC only, with a line saying when it was saved. `//gs update findall` runs only that copy.
- No GitHub token is used or needed.

| File | Version | Notes |
|---|---|---|
| gs_update.lua | 1.2.0 | findAll upload/download removed; local copy kept |
| data/Mythrandiir_SAM.lua | v1.08 | Unchanged. |
| data/Shadowhammer_WAR.lua | v1.08 | Unchanged. |
| data/Shadowhammer_THF.lua | v1.04 | Unchanged. |

## v1.0.15
New: `//gs update` now shares findAll data between PCs before it updates anything.

- `data/export_findall/<Name>.lua` keeps the newest findAll data for Shadowhammer, Mythrandiir, Scracheebrat and Vayne. Each copy starts with a line saying when and on which PC it was saved.
- Step 1 (first, every `//gs update`; `//gs update findall` runs only this step):
  - The character you're logged in as: findAll keeps that file current, so it's copied in (it's the newest copy anywhere).
  - Other characters' findAll files on this PC only fill an empty slot, marked "age unknown".
  - Then each export is compared with GitHub's `findall-data` branch: newer on GitHub -> downloaded; newer here -> uploaded.
- Uploading needs a GitHub token in `GearSwap/github_token.txt` (classic token with `public_repo` scope, from an account with write access to the repo). Without it a PC only downloads.
- Step 2: the normal release update. It never touches `data/export_findall` or `github_token.txt`, and neither is ever part of a release.
- If GitHub can't be reached, step 1 says so and step 2 still runs.

| File | Version | Notes |
|---|---|---|
| gs_update.lua | 1.1.0 | findAll export sharing |
| .gitignore | - | github_token.txt and data/export_findall/ added |
| data/Mythrandiir_SAM.lua | v1.08 | Unchanged. |
| data/Shadowhammer_WAR.lua | v1.08 | Unchanged. |
| data/Shadowhammer_THF.lua | v1.04 | Unchanged. |

## v1.0.14
New: `//gs update` - installs the newest release straight from GitHub (github.com/thrydwolfvalefor/gearswap) and reloads GearSwap.

| Command | What it does |
|---|---|
| `//gs update` | Newer release on GitHub? Downloads only the files that changed, installs them, reloads. |
| `//gs update check` | Only says which release GitHub has. |
| `//gs update force` | Installs even if not newer, and also replaces job files in data/ edited on this PC. |
| `//gs update previous` | Back to the release before yours. |
| `//gs update 1.0.14` | That exact release. |
| `//gs update list` | Releases you can pick. |

- A release = the whole GearSwap addon plus the job files in data/ (Shadowhammer, Mythrandiir, later Vayne and Scracheebrat) and the notes file.
- manifest.txt lists every file with its size and checksum; downloads are checked (size, checksum, .lua compiles) before anything is written.
- Replaced files are backed up to `data/backups/update v<old> <date time>/`. A failed write puts everything back.
- A job file edited on a PC since its last update is kept (and reported) unless you use force. data/backups, data/export, releases and files the release doesn't list are never touched; nothing is deleted.
- Files: new gs_update.lua and manifest.txt; gearswap.lua gets the `update` command and a help line (core version stays 0.940).

| File | Version | Notes |
|---|---|---|
| gearswap.lua / gs_update.lua | 0.940 + gs_update 1.0.0 | //gs update |
| data/Mythrandiir_SAM.lua | v1.08 | Unchanged. |
| data/Shadowhammer_WAR.lua | v1.08 | Unchanged. |
| data/Shadowhammer_THF.lua | v1.04 | Unchanged. |

## v1.0.13
| File | Version | Notes |
|---|---|---|
| data/Mythrandiir_SAM.lua | v1.08 | Kasuga Kabuto +2 (TP, DT) and Chirich Ring +1 x2 (TP, DT): Store TP 59, TP set DT-32, DT set DT-47. WAR v1.08 and THF v1.04 unchanged. |

## v1.0.12
| File | Version | Notes |
|---|---|---|
| data/Mythrandiir_SAM.lua | v1.07 | Kas. Sune-Ate +2 in physical WS sets, TP Normal/Defense and Sengikori (Atk+60, PDL+7%); Wakido Sune. +4 kept for TP Acc, magical WSs, Ageha/Hobaku, DT and Idle. |
| data/Shadowhammer_WAR.lua | v1.08 | Boii Mufflers +2, Cuisses +2, Calligae +1 (first release with this version). |
| data/Shadowhammer_THF.lua | v1.04 | Unchanged. |

## v1.0.11
| File | Version | Notes |
|---|---|---|
| data/Mythrandiir_SAM.lua | v1.06 | Fotia Gorget is the default WS neck (Kasha, Shoha, Gekko, Yukikaze, Rana, Impulse Drive, Stardiver, Ageha...); Fudo keeps Rep. Plat. Medal, magical WSs keep Sibyl Scarf. WAR v1.07 and THF v1.04 unchanged. |

## v1.0.10
| File | Version | Notes |
|---|---|---|
| data/Mythrandiir_SAM.lua | v1.05 | Kasuga Kote +2 in every WS set and for Sekkanoki (WSD+8 Atk+52); TP keeps Wakido Kote +4 (Store TP). WAR v1.07 and THF v1.04 unchanged. |

## v1.0.9
| File | Version | Notes |
|---|---|---|
| data/Mythrandiir_SAM.lua | v1.04 | Fotia Belt in every WS set (replaces the Snow / Shadow / Flame Belt picks). WAR v1.07 and THF v1.04 unchanged. |

## v1.0.8
| File | Version | Notes |
|---|---|---|
| data/Shadowhammer_THF.lua | v1.04 | Full Skulker's +1 set named directly (Skulk. Armlets +1 for Sneak Attack WS, Skulk. Culottes +1 for Despoil, Skulker's Vest +1 for Conspirator); v1.03's load-time bag check removed (could pick base pieces on login). Skulker's +1 kept out of TP/WS sets (Pillager's +4 stronger per slot). Other job files unchanged. |

## v1.0.7
| File | Version | Notes |
|---|---|---|
| data/Shadowhammer_THF.lua | v1.03 | Skulker's Vest +1 for Conspirator; Skulker's slots (Conspirator body, Sneak Attack WS hands, Despoil legs) pick the +1 automatically when it's in your bags at load (//gs reload after an upgrade), the base piece until then. Other job files unchanged. |

## v1.0.6
| File | Version | Notes |
|---|---|---|
| data/Mythrandiir_SAM.lua | v1.03 | Kasuga Domaru +2 / Haidate +2 in TP, DT, Idle (Domaru also in WS); Moonshade Earring in WS sets; Snow / Shadow / Flame Belt per WS skillchain property. WAR v1.06 and THF v1.02 unchanged. |

## v1.0.5
| File | Version | Notes |
|---|---|---|
| data/Shadowhammer_THF.lua | v1.02 | New Skulker's pieces: Despoil set = Skulker's Culottes + Skulk. Poulaines +1 (base Poulaines gone); Sneak Attack up at a WS (no Trick Attack) -> Skulker's Armlets ("Sneak Attack"+20); Conspirator -> Skulker's Vest. WAR v1.06 and SAM v1.02 unchanged. |

## v1.0.4
| File | Version | Notes |
|---|---|---|
| data/Shadowhammer_THF.lua | v1.01 | Ammo left alone while a ranged weapon is equipped (kept for pulling); with the range slot empty, ammo swaps by set/mode. TH set: Skulk. Poulaines +1, Per. Lucky Egg back in (only without a ranged weapon). WAR v1.06 and SAM v1.02 unchanged. |

## v1.0.3
| File | Version | Notes |
|---|---|---|
| data/Mythrandiir_SAM.lua | v1.02 | Kas. Sune-Ate +1 added for Sengikori (JA and WS while the buff is up). WAR v1.06 and THF v1.00 unchanged. |
| data/Mythrandiir_SAM_Notes from AI.txt | - | Notes file now included in releases. |

## v1.0.2
| File | Version | Notes |
|---|---|---|
| data/Mythrandiir_SAM.lua | v1.01 | Slot-by-slot BiS pass: Oshasha's Treatise ammo in every set, Ethereal Earring in TP/DT. WAR v1.06 and THF v1.00 unchanged. |

## v1.0.1
The release now holds the whole GearSwap addon (every core file, libs, gear,
gear_inspection, templates, beta_examples_and_information, version_history)
so it works for someone who has never installed GearSwap. Same job files as
v1.0.0. Personal backups, exports and notes are left out.

## v1.0.0
First combined release (job files only, replaced by v1.0.1).

| File | Version | Notes |
|---|---|---|
| data/Shadowhammer_WAR.lua | v1.06 | WAR: Upheaval / Ukko's Fury / King's Justice / Steel Cyclone / Fell Cleave / Savage Blade sets |
| data/Shadowhammer_THF.lua | v1.00 | THF: Rudra's Storm / Shark Bite / Evisceration / Exenterator / Aeolian Edge / Savage Blade, TH toggle, weapon cycle |
| data/Mythrandiir_SAM.lua  | v1.00 | SAM: Store TP TP sets, STR WS set + magical WS set, Sekkanoki / Reive overlays, weapon cycle (Hachimonji / Kaja Lance / Torigashira), next-gear roadmap |
