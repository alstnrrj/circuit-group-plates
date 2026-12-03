# Plates in Circuit Group

A Factorio 2.1 mod that moves signage plates into the **Circuit** tab of [Schall Circuit Group for 2.1](https://mods.factorio.com/mod/SchallCircuitGroup21) or [QuingKhaos' Circuitry Group](https://mods.factorio.com/mod/khaoscircuitrygroup), instead of the bottom of Logistics or a separate tab.

![The Circuit & Signs tab icon: an advanced combinator with a copper text plate](thumbnail.png)

- Mod portal: https://mods.factorio.com/mod/circuit-group-plates
- Internal name: `circuit-group-plates`

## What it does

- Moves the **Text Plates** subgroup (including plates added by **Even More Text Plates 2.0**) and the **Display Plates** subgroup into the Circuit tab, below the circuit mod's own rows.
- Renames the tab to **Circuit & Signs**.
- Gives the tab a new icon: an advanced combinator with a copper text plate.

## Requirements

- **One of** Schall Circuit Group for 2.1 or QuingKhaos' Circuitry Group. Both are optional dependencies because Factorio cannot express "one of". Without either, this mod does nothing.
- Text Plates, Even More Text Plates 2.0, Display Plates - Forked (all optional; whatever is installed gets moved).

## Adding or removing the mod

Item groups only exist while the game loads, so changes apply after restarting the game. The mod is safe to add to or remove from an existing save.

## How it works

Everything happens in `data-final-fixes.lua`, so it runs after Text Plates and Display Plates have set up their own subgroups:

1. Finds the circuit tab: item group `circuit` (Schall Circuit Group for 2.1) or `circuitry` (QuingKhaos' Circuitry Group).
2. Renames the tab and replaces its icon.
3. Moves the `textplates` and `display-plates` subgroups into the tab, after the circuit mod's own rows.

## Credits and license

- The tab icon and thumbnail combine the advanced combinators technology icon from Factorio (Wube Software Ltd.) and the copper text plate sprite from Text Plates (Earendel and gheift, GNU LGPLv3). See [CREDITS.txt](CREDITS.txt).
- License: GNU LGPLv3. See [LICENSE](LICENSE).
