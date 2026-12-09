<div align="center">

# Roblox UI Kits

A collection of ready-to-use Roblox interface kits.
Drop a model into Studio, press Play, and every kit works out of the box.

[![Roblox Studio](https://img.shields.io/badge/Roblox%20Studio-ready-00A2FF?logo=robloxstudio&logoColor=white)](https://create.roblox.com/docs/studio)
[![Luau](https://img.shields.io/badge/Luau-scripts-2C2D72?logo=lua&logoColor=white)](https://luau.org)
[![Kits](https://img.shields.io/badge/kits-15-brightgreen)](#kits)
[![License: MIT](https://img.shields.io/github/license/EvannT-acc/roblox-ui-kits)](LICENSE)
[![Release](https://img.shields.io/github/v/release/EvannT-acc/roblox-ui-kits)](https://github.com/EvannT-acc/roblox-ui-kits/releases)
[![Discussions](https://img.shields.io/github/discussions/EvannT-acc/roblox-ui-kits)](https://github.com/EvannT-acc/roblox-ui-kits/discussions)
[![Last commit](https://img.shields.io/github/last-commit/EvannT-acc/roblox-ui-kits)](https://github.com/EvannT-acc/roblox-ui-kits/commits/main)
[![Repo size](https://img.shields.io/github/repo-size/EvannT-acc/roblox-ui-kits)](https://github.com/EvannT-acc/roblox-ui-kits)
[![Stars](https://img.shields.io/github/stars/EvannT-acc/roblox-ui-kits?style=flat)](https://github.com/EvannT-acc/roblox-ui-kits/stargazers)

![Showcase hub](docs/images/showcase-hub.jpg)

</div>

## Live Showcase

Every kit runs live in one Roblox place. Walk into a glass booth to open a kit, then press **HUB** at the top left to come back.

To try it in Studio, open [`showcase/showcase.rbxl`](showcase/showcase.rbxl), press Play, then **PLAY** on the main menu.

| | |
| --- | --- |
| ![Showcase booths](docs/images/showcase-booths.jpg) | ![Showcase stage](docs/images/showcase-stage.jpg) |

## Kits

| Kit | Kit | Kit |
| --- | --- | --- |
| [Main Menu](#main-menu) | [HUD Kit](#hud-kit) | [Shop and Index Buttons](#shop-and-index-buttons) |
| [Square Shine Buttons](#square-shine-buttons) | [Roll and Reward Reveal](#roll-and-reward-reveal) | [Skill Tree](#skill-tree) |
| [Admin Panel](#admin-panel) | [Nametag Kit](#nametag-kit) | [Top Donators](#top-donators) |
| [UI Pack](#ui-pack) | [Limited Store](#limited-store) | [Steal Egg Kit](#steal-egg-kit) |
| [Christmas UI Kit](#christmas-ui-kit) | [Sakura Clash](#sakura-clash) | [Street Sumo](#street-sumo) |

Each kit is a single `.rbxm` file in [`kits/`](kits) with its own scripts, assets and sounds. No kit depends on another, so you can install one or several in the same game.

## Getting Started

1. Download a kit from [`kits/`](kits) (open the file, then **Download raw file**), or every kit at once from the latest [release](https://github.com/EvannT-acc/roblox-ui-kits/releases/latest).
2. In Studio, right-click the service named in the kit's install line and choose **Insert from File...**. You can also drag the `.rbxm` into the viewport.
3. Follow the install line below. Every kit also contains a `README` script with the same steps and the list of settings.
4. Press Play.

Settings live in each kit's config module or attributes. Kits that save data need a published game with **Game Settings > Security > Enable Studio Access to API Services** turned on to save in Studio.

## Main Menu

Animated title screen with a live 3D scene where your avatar turns into props. Play, Settings and Credits included.

**Install:** drag `MainMenu` into `StarterGui`.

![Main Menu](docs/images/main-menu.jpg)

## HUD Kit

Complete game HUD: shop, daily and time rewards, codes, lucky wheel, Robux offers, gifting and settings.

**Install:** drag `MainHUD` into `StarterGui`.

| | |
| --- | --- |
| ![HUD Kit](docs/images/hud-kit.jpg) | ![HUD Kit shop](docs/images/hud-shop.jpg) |

## Shop and Index Buttons

Large animated buttons with an inner stroke, falling icons and click particles.

**Install:** drag `Ui Buttons` into `StarterGui`.

![Shop and Index Buttons](docs/images/shop-index-buttons.jpg)

## Square Shine Buttons

Compact square buttons with a shine that sweeps across on hover.

**Install:** drag `Shop Rebirth UI` into `StarterGui`.

![Square Shine Buttons](docs/images/square-shine-buttons.jpg)

## Roll and Reward Reveal

A Roll button and a horizontal spinner that slows down and lands on a reward picked by weight.

**Install:** drag `Roll` into `StarterGui`.

![Roll and Reward Reveal](docs/images/roll-reveal.jpg)

## Skill Tree

Honeycomb skill tree with four paths, zoom and drag, upgrade costs and saving.

**Install:** drag `1 - StarterGui` into `StarterGui` and **Ungroup** it. Press `K` in game.

![Skill Tree](docs/images/skill-tree.jpg)

## Admin Panel

Styled admin panel on top of the HD Admin engine: dashboard, commands, players, moderation, roles and toasts.

**Install:** drag each numbered part into the service it names, then **Ungroup** it. Press `F2` in game.

| | |
| --- | --- |
| ![Admin Panel](docs/images/admin-panel.jpg) | ![Admin commands](docs/images/admin-commands.jpg) |

## Nametag Kit

Overhead tags with role, country flag and live mic, plus a Roles panel to give roles and create custom tags.

**Install:** move the contents of the four numbered folders into the services they name. Press `H` for the Roles panel.

| | |
| --- | --- |
| ![Nametag](docs/images/nametag.jpg) | ![Roles panel](docs/images/roles-panel.jpg) |

## Top Donators

Global top donor board, a donate window and world effects that grow with the donation, from a parachute drop to a starfall.

**Install:** drag `TopDonatorsBoard` into `Workspace`. It installs itself when the game starts.

| | |
| --- | --- |
| ![Top Donators](docs/images/top-donators.jpg) | ![Donate window](docs/images/donate-window.jpg) |

## UI Pack

Full simulator interface: HUD, store, index, inventory, lucky wheel, rebirth, trading, world pads and a cash leaderboard.

**Install:** insert the model and **Ungroup** it. Each folder is named after the service it goes in.

| | |
| --- | --- |
| ![UI Pack](docs/images/ui-pack-hud.jpg) | ![UI Pack store](docs/images/ui-pack-store.jpg) |
| ![UI Pack index](docs/images/ui-pack-index.jpg) | ![UI Pack lucky wheel](docs/images/ui-pack-wheel.jpg) |

## Limited Store

Seasonal store with three limited cards, live stock counters and a full card reveal.

**Install:** drag `Limited Store Kit` into `Workspace`. Its installer moves every piece into place.

| | |
| --- | --- |
| ![Limited Store](docs/images/limited-store.jpg) | ![Limited Store reveal](docs/images/limited-store-reveal.jpg) |

## Steal Egg Kit

Egg and pet game UI with its world stalls: Robux shop, trail shop, pet index, fuse machine, sell pets, free gift and a money leaderboard.

**Install:** drag each of the five numbered folders into the service it names, then **Ungroup** it.

| | |
| --- | --- |
| ![Steal Egg Kit](docs/images/steal-egg-world.jpg) | ![Steal Egg Kit shop](docs/images/steal-egg-shop.jpg) |
| ![Steal Egg Kit trail shop](docs/images/steal-egg-trails.jpg) | ![Steal Egg Kit pet index](docs/images/steal-egg-index.jpg) |
| ![Steal Egg Kit fuse machine](docs/images/steal-egg-fuse.jpg) | ![Steal Egg Kit sell pets](docs/images/steal-egg-sell.jpg) |

## Christmas UI Kit

Frosty HUD with playtime chests, a shelf shop, a backpack, Christmas sale packs, an advent calendar and hidden presents to search for.

**Install:** drag each of the five numbered models into the service it names, then **Ungroup** it.

![Christmas UI Kit](docs/images/christmas-hud.jpg)

| | |
| --- | --- |
| ![Christmas shop](docs/images/christmas-shop.jpg) | ![Advent calendar](docs/images/christmas-advent.jpg) |

## Sakura Clash

Anime lobby with a 3D hero scene and twelve menus: units, summon, season pass, shop, quests, inventory, loadout, emotes, friends, mail and settings.

**Install:** move the contents of the four numbered folders into the services they name.

![Sakura Clash lobby](docs/images/sakura-lobby.jpg)

| | |
| --- | --- |
| ![Sakura Clash summon](docs/images/sakura-summon.jpg) | ![Sakura Clash units](docs/images/sakura-units.jpg) |

## Street Sumo

Street poster style game UI: HUD, nine menus, two side drawers, a custom hotbar and live donation boards with a top donor statue.

**Install:** move the items inside each numbered folder into the service with the same name. Folder 6 holds optional demo tools.

| | |
| --- | --- |
| ![Street Sumo](docs/images/street-sumo-hud.jpg) | ![Street Sumo rebirth](docs/images/street-sumo-rebirth.jpg) |

## Repository Structure

| Path | Contents |
| --- | --- |
| `kits/` | Kit models (`.rbxm`), one file per kit |
| `showcase/showcase.rbxl` | Showcase place with every kit installed |
| `showcase/showcase-switcher.client.luau` | Booths, HUB button and kit switching used in the showcase |
| `docs/images/` | Screenshots used in this README |
| `.github/` | Issue templates, contributing guide, code of conduct, security and accessibility notes |
| `LICENSE` | MIT License |

## Monetization Notes

Every kit that sells something uses `0` as a placeholder ID. With a `0` ID, purchases are granted for free in Studio so you can test the flow, and the button reports that the item is not set up in a live game. Replace each `0` with your own Developer Product or Game Pass ID from the Creator Dashboard before publishing. The Limited Store is the exception: its demo purchases are always free until you wire it to `MarketplaceService` as described in its section. In the Steal Egg Kit, a Robux button with a `0` ID does nothing until you set its ID, while trails can always be bought with in-game cash.

## Community

| Want to | Go to |
| --- | --- |
| Ask a question or get help with a kit | [Discussions > Q&A](https://github.com/EvannT-acc/roblox-ui-kits/discussions/categories/q-a) |
| Show a game that uses a kit | [Discussions > Show and tell](https://github.com/EvannT-acc/roblox-ui-kits/discussions/categories/show-and-tell) |
| Share an idea | [Discussions > Ideas](https://github.com/EvannT-acc/roblox-ui-kits/discussions/categories/ideas) |
| Report a bug or request a kit | [Open an issue](https://github.com/EvannT-acc/roblox-ui-kits/issues/new/choose) |
| Improve a kit or the docs | [Contributing guide](.github/CONTRIBUTING.md) |
| Report a security problem privately | [Security policy](.github/SECURITY.md) |
| Check device and input support | [Accessibility notes](.github/ACCESSIBILITY.md) |

To be notified when a new kit is released, click **Watch > Custom > Releases** at the top of this page. Every kit is also attached to each [release](https://github.com/EvannT-acc/roblox-ui-kits/releases) for a one-click download.

Everyone taking part is expected to follow the [Code of Conduct](.github/CODE_OF_CONDUCT.md).

## Usage

Every kit is free to use in any game, including commercial projects. Change, extend or restyle anything you like.

The code and assets in this repository are released under the [MIT License](LICENSE). The third-party assets listed below keep their own licenses and terms.

## Third-Party Assets

- UI Pack icons by **@gvesster** (Free Icon Pack and Eggs Icon Pack)
- Admin commands powered by the **HD Admin** engine. See `Workspace > HD Admin > LICENSE` inside the Admin Panel kit
- Limited Store sounds are free public Roblox and ProSoundEffects sounds from the Creator Store
- Steal Egg Kit 3D shop models (stalls, Fuse Machine, gift chest, pad rings, leaderboard stand) use free public assets from the Creator Store
