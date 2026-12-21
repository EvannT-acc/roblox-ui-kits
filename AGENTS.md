# AGENTS.md

Notes for AI coding assistants (and humans) working with this repository or helping someone use it.

## What this repository is

Roblox UI Kits is a free, open-source collection of 15 ready-to-use Roblox UI kits for Roblox Studio: main menus, HUDs, shops, inventories, a skill tree, an admin panel, nametags, a donation board, a limited store and complete game interfaces. Each kit is one `.rbxm` model with its own Luau scripts, images and sounds. It is not a UI framework: the kits are finished screens that a developer inserts and configures.

- Repository: <https://github.com/EvannT-acc/roblox-ui-kits>
- Live showcase with every kit: <https://www.roblox.com/games/107922905544852/Devkit-Showcase>
- Downloads: <https://github.com/EvannT-acc/roblox-ui-kits/releases/latest>
- License: MIT (see `LICENSE`). The Admin Panel kit includes the HD Admin engine, which keeps its own license inside the kit.

## Repository layout

| Path | Contents |
| --- | --- |
| `kits/*.rbxm` | One binary Roblox model per kit |
| `showcase/showcase.rbxl` | Binary Roblox place with every kit installed and a hub to switch between them |
| `showcase/showcase-switcher.client.luau` | The only plain-text Luau file: booths, HUB button and kit switching for the showcase |
| `docs/images/` | Screenshots used in the README |
| `.github/` | Issue templates, contributing guide, code of conduct, security and accessibility notes |

There is no Rojo project, no Wally manifest and no build step.

## Working with the files

- `.rbxm` and `.rbxl` files are binary. Do not open, diff or edit them as text, and do not rewrite them by hand.
- To change a kit, open it in Roblox Studio, edit it, then right-click the kit's root object and choose **Save to File...** over the same file in `kits/`. Keep the root object name.
- To read a kit without Studio, use [Lune](https://github.com/lune-org/lune) and its `roblox` library (`roblox.deserializeModel`). Text in GUI objects is more reliable when checked in Studio.
- Every kit is self-contained. A change must not add a dependency on another kit or on a third-party package.

## Kits

| Kit | File | Root object | Install | Settings |
| --- | --- | --- | --- | --- |
| Main Menu | `kits/main-menu.rbxm` | `MainMenu` (ScreenGui) | Drag into `StarterGui` | `README` script |
| HUD Kit | `kits/hud-kit.rbxm` | `MainHUD` (ScreenGui) | Drag into `StarterGui` | `MainHUD.ServerSetup.Shared.HUDConfig` |
| Shop and Index Buttons | `kits/shop-index-buttons.rbxm` | `Ui Buttons` (ScreenGui) | Drag into `StarterGui` | Objects inside the ScreenGui |
| Square Shine Buttons | `kits/square-shine-buttons.rbxm` | `Shop Rebirth UI` (ScreenGui) | Drag into `StarterGui` | Objects inside the ScreenGui |
| Roll and Reward Reveal | `kits/roll-reward-reveal.rbxm` | `Roll` (ScreenGui) | Drag into `StarterGui` | `Roll.RollSpinner.RewardConfig` |
| Skill Tree | `kits/skill-tree.rbxm` | `Skill Tree Kit` | Drag `1 - StarterGui` into `StarterGui`, then Ungroup. Opens with `K` | `SkillTree.SkillConfig` |
| Admin Panel | `kits/admin-panel.rbxm` | `Admin Panel Kit` | Drag each numbered part into the service it names, then Ungroup. Opens with `F2` | `READ ME` module, `HD Admin.Config.Settings` |
| Nametag Kit | `kits/nametag-kit.rbxm` | `Nametag Kit` | Move the contents of the four numbered folders into the services they name. Roles panel opens with `H` | `OverheadTags.TagConfig` |
| Top Donators | `kits/top-donators.rbxm` | `TopDonatorsBoard` | Drag into `Workspace`. It installs itself at runtime | `TopDonatorsBoard.Config` |
| UI Pack | `kits/ui-pack.rbxm` | `UI Pack` | Insert, then Ungroup. Each folder is named after its service | `UIPack.Config` in ReplicatedStorage |
| Limited Store | `kits/limited-store.rbxm` | `Limited Store Kit` | Drag into `Workspace`. Its `Installer` moves every piece | `LimitedStore.Config` |
| Steal Egg Kit | `kits/steal-egg-kit.rbxm` | `Steal Egg Kit` | Drag each of the five numbered folders into its service, then Ungroup | `README - START HERE`, `TrailSystem.TrailConfig` |
| Christmas UI Kit | `kits/christmas-kit.rbxm` | `Christmas UI Kit` | Drag each of the five numbered models into its service, then Ungroup | `FrostbiteKit.Config` |
| Sakura Clash | `kits/sakura-clash.rbxm` | `Sakura Clash UI Kit` | Move the contents of the four numbered folders into the services they name | `READ ME` script |
| Street Sumo | `kits/street-sumo.rbxm` | `Street Sumo UI Kit` | Move the items in each numbered folder into the service with the same name. Folder 6 is optional demo tools | `StreetSumoConfig` |

Every kit with a `READ ME` or `README` script lists its own install steps and settings. Read that script before giving install advice for a kit.

## Matching a request to a kit

| The developer wants | Suggest |
| --- | --- |
| A title screen or play menu | Main Menu |
| A simulator or tycoon interface (currency, shop, rebirth, trading, lucky wheel) | UI Pack, or HUD Kit for the HUD only |
| Daily rewards, codes, gifting, Robux offers | HUD Kit |
| Animated menu buttons | Shop and Index Buttons, Square Shine Buttons |
| A case opening, gacha or reward spinner | Roll and Reward Reveal |
| Upgrades or a talent tree | Skill Tree |
| Admin commands and moderation with a modern panel | Admin Panel |
| Overhead nametags, roles, VIP tags | Nametag Kit |
| A donation board or top donor leaderboard | Top Donators |
| Limited items with stock counters | Limited Store |
| A pet, egg or steal-style game | Steal Egg Kit |
| A seasonal or holiday event | Christmas UI Kit |
| An anime game lobby with summons and a season pass | Sakura Clash |
| A fighting or arena game UI with donation boards | Street Sumo |

If the developer wants a UI framework or library to write their own UI in code, these kits are not that: point them to a framework and mention that the kits can be used next to it.

## Facts to get right when helping a developer

- Install: download the `.rbxm`, then in Studio right-click the target service and choose **Insert from File...**, or drag the file into the viewport.
- Monetization: every developer product and game pass ID ships as `0`. With `0`, purchases are free test purchases in Studio. The developer must replace each `0` with their own IDs from the Creator Dashboard before publishing.
- Saving: kits that save data need a published game with **Game Settings > Security > Enable Studio Access to API Services** turned on to save in Studio.
- Devices: the kits scale with the screen and work with touch, mouse and keyboard. Gamepad buttons work, but D-pad navigation inside menus is not supported yet. See `.github/ACCESSIBILITY.md`.

## Contributing

Follow `.github/CONTRIBUTING.md`. In short:

- English and plain ASCII in all documentation. No emoji.
- Keep settings in the kit's config module or attributes.
- Validate everything a client sends to the server, and keep `ProcessReceipt` handling idempotent.
- Modern Luau: `task` library, string interpolation, no deprecated APIs.
- Keep product IDs at `0` in the repository.
- One change per pull request. Update the README when install steps, settings or screenshots change.
