# Roblox UI Kit

Add hover, gamepad focus and activation feedback to Roblox buttons. Includes a three-color trail shop demo. Everything runs locally with built-in UI objects and no asset IDs.

## Try it in a blank place

1. In Studio, open StarterPlayer → StarterPlayerScripts.
2. Create a ModuleScript named ButtonFx and replace its contents with ButtonFx.luau.
3. Beside it create a LocalScript named Shop and paste Shop.client.luau.
4. Press Play. Activate Seafoam, Apricot or Lilac. The header should update to match. This is a selection preview with no currency, purchases or saved state.

## Attach to your own button

From a LocalScript next to both the module and a TextButton named Buy, use

    local fx = require(script.Parent:WaitForChild("ButtonFx"))
    local detach = fx.attach(script.Parent:WaitForChild("Buy"))
    -- Call detach() when removing the effect.

Use a centered anchor for symmetrical scaling and reserve 4% extra space. Each button must be free of other UIScale objects. Attach once. Cleanup runs on destruction or when you call detach. Handle purchase validation separately on the server.

## Checks

Run `luau test.luau` from the checkout to verify scale priority. In Studio check mouse hover, gamepad selection and touch activation. Try rapid taps, then remove the panel during a pulse and check Output for errors. Offline tests cover scale selection only.

MIT licensed.

[Contributing](CONTRIBUTING.md) · [Roadmap](ROADMAP.md) · [MIT](LICENSE)
