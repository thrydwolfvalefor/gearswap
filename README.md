# findall-data

Shared findAll exports for GearSwap's `//gs update` (gs_update.lua 1.1.0+, release v1.0.15+).
Not part of any GearSwap release: `//gs update` installs releases from `main` / `v<version>` only.

- `export_findall/<Name>.lua` = the newest known findAll data file for that character
  (Shadowhammer, Mythrandiir, Scracheebrat, Vayne).
- Line 1 is a stamp: `-- export_findall <Name> saved <epoch> (<UTC>) on <PC>`; the rest is the
  findAll `data/<Name>.lua` file unchanged.
- Every `//gs update` compares its `GearSwap/data/export_findall/` with this branch: the newer stamp
  wins (download or upload). The character logged in on that PC always counts as newest.
- Uploads use the GitHub contents API with a token from `GearSwap/github_token.txt` on that PC.
