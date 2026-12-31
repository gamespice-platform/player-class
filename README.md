[![Player Class - GameSpice addon](https://raw.githubusercontent.com/gamespice-platform/player-class/main/docs/banner.png)](https://moddingcommunity.com/a/39-gs-player-class)

Player classes (health, speed, loadout, abilities) as a small document a dedicated server can check without loading any content.

Requires Godot 4.7+.

A class change is recorded and applied on the next spawn, so nobody changes health or weapons mid-fight. A dead player gets the change immediately.

## What it does

| Feature | State |
| --- | --- |
| Class definition: health, armour, movement multipliers, mass, abilities, limits, entitlement (`GSPlayerClassDef`) | Works |
| Presets: `single`, `team_shooter` (six classes), `asymmetric` | Works |
| Rules for when a choice is made and lands: `standard`, `instant`, `competitive`, `fixed` | Works |
| Per-team limits and a readable refusal (`request` returns an error) | Works |
| Pending class that lands at the next spawn | Works |
| Client mirror of current and pending class | Works |

## Install / Getting started

1. Copy `addons/gs_player_class/`, `addons/gs_player/` and `addons/gs_core/` into your project.
2. Enable all three in *Project > Project Settings > Plugins*.

Needs Godot 4.7+.

```bash
git clone https://github.com/gamespice-platform/player-class
cp -r player-class/addons/gs_player_class your-project/addons/   # then enable the plugin; copy gs_core too
```

## Use

```gdscript
var classes := GSPlayerClassManager.new()
classes.catalogue = GSPlayerClassCatalogue.team_shooter()
classes.rules     = GSPlayerClassRules.standard()
classes.team_fn   = func(key): return teams.team_of(key)
classes.alive_fn  = func(key): return roster.get_record(key).alive
add_child(classes)
classes.setup()

var res := classes.request("ada", &"sniper")
if not res.ok:
    hud.say(res.error.message)   # "Your side already has 2 Sniper."

classes.pending_of("ada")        # &"sniper", not active yet
classes.class_of("ada")          # still the old class
classes.apply_pending("ada")     # call on spawn
```

A class names its loadout, model, animation set and abilities; it does not contain them. A client resolves the ids to content through a catalogue.

## Why a request is refused

Every refusal is a `GSResult` with a message for the player.

| Rule | Message |
| --- | --- |
| `limit_per_team` | "Your side already has 2 Sniper." |
| `teams` | "Breacher is not available to your side." |
| `requires_entitlement` | "You do not have Heavy." The check is supplied by your game. |
| `allow_midround_change` | "Classes are locked once the round has started." |

`options_for(key)` lists every class with `available`, `why`, `taken` and `limit`, for a class-select screen.

## Classes

| Class | Purpose |
| --- | --- |
| `GSPlayerClassDef` | One class: health, armour and absorption, movement multipliers, mass, content ids, abilities, team restrictions, limits, entitlement. |
| `GSPlayerClassCatalogue` | The set of classes. Presets: `single`, `team_shooter` (six classes), `asymmetric`. |
| `GSPlayerClassRules` | When a choice may be made and when it lands. Presets: `standard`, `instant`, `competitive`, `fixed`. Layered like every `GSConfig`. |
| `GSPlayerClassManager` | Current and pending class, limits, entitlements, and a mirror for clients. |

Use `single()` for a game without classes, so health and speed come from the same place as in every other mode.

Armour: `var hit := def.absorb(50.0, current_armour)` returns `health_damage` and `armour_left`.

See [docs/design.md](docs/design.md).

## Used by

### Zee's Games

Zee's Games is a collection of games I made on GameSpice, for demonstration and for fun. They show what the platform can do, and they run on live servers you can join. Anybody can create games on GameSpice, and each addon is its own repository and can be used separately from the games and from the rest of GameSpice.

These games vendor it:

- [Fatal Contact](https://zeesgames.com/fatal-contact)
- [Airdrift](https://zeesgames.com/airdrift)
- [Playlot](https://zeesgames.com/playlot)
- [Hungario](https://zeesgames.com/hungario)
- [Buses From Hell](https://zeesgames.com/buses-from-hell)
- [Smash Copter](https://zeesgames.com/smash-copter)
- [Zombie Zone](https://zeesgames.com/zombie-zone)
- [Hide n Seek](https://zeesgames.com/hide-n-seek)
- [Prop Hunt](https://zeesgames.com/prop-hunt)
- [Murder Mystery](https://zeesgames.com/murder-mystery)
- [Deathrun](https://zeesgames.com/deathrun)
- [Dangerous Delivery](https://zeesgames.com/dangerous-delivery)
- [Look At Me](https://zeesgames.com/look-at-me)

The whole collection is at [zeesgames.com](https://zeesgames.com).

## Documentation

- [`docs/design.md`](docs/design.md): Why the addon is shaped the way it is.

## Status

GameSpice is still a big work in progress and in active development. A lot of it works, but it is not ready yet.

GameSpice and the games built on it are now over 1.5 million lines of code as a whole. There is a lot to it, and that is a big part of why things take time. It is developed by one person right now, [gamemann](https://github.com/gamemann).

Expect rough edges and breaking changes. No dates are promised. Report problems on the [issue tracker](https://github.com/gamespice-platform/player-class/issues).

## Licence

MIT licence, see [LICENSE](LICENSE). The only closed part of the [**GameSpice**](https://gamespice.net) platform is the web back end; you can use your own instead of GameSpice's.
