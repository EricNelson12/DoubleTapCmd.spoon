# DoubleTapCmd.spoon

A [Hammerspoon](https://www.hammerspoon.org) Spoon that opens Mission Control when you double-tap Cmd. Normal Cmd shortcuts don't trigger it.

## Install

1. Install [Hammerspoon](https://www.hammerspoon.org) (`brew install --cask hammerspoon`), open it, and allow it under **System Settings > Privacy & Security > Accessibility**.
2. Clone this repo into your Spoons folder:
   ```sh
   git clone https://github.com/EricNelson12/DoubleTapCmd.spoon.git ~/.hammerspoon/Spoons/DoubleTapCmd.spoon
   ```
3. Add this to `~/.hammerspoon/init.lua`:
   ```lua
   hs.loadSpoon("DoubleTapCmd"):start()
   ```
4. Choose **Reload Config** from the Hammerspoon menu bar icon.

## Settings

Set these before `start()`.

- **`delay`:** the longest gap between the two taps, in seconds. The default is `0.4`.
- **`action`:** the function to run. The default opens Mission Control.

```lua
hs.loadSpoon("DoubleTapCmd")
spoon.DoubleTapCmd.delay = 0.3
spoon.DoubleTapCmd.action = function() hs.application.launchOrFocus("Finder") end
spoon.DoubleTapCmd:start()
```

## License

[MIT](LICENSE)
