# QualesTweaks

A DCTModKit mod for DataCenter Tycoon: Quales' personal balance tweaks. Mostly quality-of-life
caps raised and a few new hardware parts - nothing that patches the game's exe, everything goes
through DCTModKit's data-tweak system or its Lua reflection API.

## How it's made

Three mechanisms, by increasing complexity:

- **`tweaks/balance.json`** - plain data tweaks. Each entry names a `target` (`settings:ClassName`
  for a game settings class, `asset:/Game/...` for one specific data asset, or `all:ClassName` for
  every live instance of a class) and a `set`/`mul` of fields to overwrite. DCTModKit applies these
  itself; no Lua loop needed.
- **`parts/*.json`** - new hardware parts (RAM, GPU, storage). Each is a clone of an existing part
  (`base`) with a new `id` and some fields overridden (`set`), registered into the game's live
  hardware catalog at the main menu, before a save loads.
- **`main.lua`** - everything the two JSON-driven systems can't reach: values that live on a
  `UPrimaryDataAsset` rather than a settings class (water mains flow, live product slots), or need
  a live instance lookup and a bit of logic (UPS/UPS Large sharing one class, Mini Reactor, Coolant
  Distribution Unit). Runs on `game_ready`, `data_reloaded` and every 2000 ticks, so it also catches
  things that spawn or reload after the mod starts.

## What's tweaked

Caps and rates (`tweaks/balance.json` unless noted):

| Tweak | Game default | This mod |
|---|---|---|
| Bot Hub max machines | 64 | 1024 |
| Regular bot max targets | 16 | 128 |
| Bot Hub upgraded range | 60 m | 1024 m |
| Regular bot station max range | 25 m | 512 m |
| UPS capacity | 8 kW | 40 kW |
| UPS Large capacity | 30 kW | 400 kW |
| Mini Reactor capacity *(main.lua)* | 400 kW | 1600 kW |
| Coolant Distribution Unit *(main.lua)* | 35 kW / 17.5 L/min | 175 kW / 87.5 L/min |
| Max hall stage water mains flow *(main.lua)* | 600 L/min | 2000 L/min |
| Max active projects *(main.lua)* | 16 | 64 |
| Max live products *(main.lua)* | 16 | 256 |
| Workbench fit/flash/burn-in time | - | x0.25 (faster blade building and repair) |
| Technician max blade spares | 8 | 32 |

Renames (`tweaks/balance.json`): ByteCoin -> Bitcoin, HypeCoin -> DogeCoin, GreenHash -> Ethereum.

New hardware parts: NVMe 122 TB and 256 TB storage drives (`parts/storage.json`), a 512 GB RAM
stick and an RX101 GPU, tier 6, 1300 W so 8 fit per mainframe (`parts/rubin.json`).

Want different numbers? Edit the values in `tweaks/balance.json` or `main.lua` directly - no
rebuild needed, they just take effect next time the mod (re)loads.

## Installing

From the [latest release](../../releases/latest), grab `QualesTweaks.zip` and extract it straight
into your `DCTMods` folder, so you end up with:

```
DCTMods/QualesTweaks/
  main.lua
  mod.json
  tweaks/balance.json
  parts/rubin.json
  parts/storage.json
```

Requires DCTModKit to be installed (not the Steam Workshop version of the game's mod support).

## License

MIT - see [LICENSE](LICENSE).
