--- === DoubleTapCmd ===
---
--- Double-tap Cmd to open Mission Control, or to run any function you choose.

local obj = {}
obj.__index = obj

obj.name = "DoubleTapCmd"
obj.version = "1.0"
obj.author = "Eric Nelson"
obj.license = "MIT - https://opensource.org/licenses/MIT"

--- DoubleTapCmd.delay
--- Variable
--- Longest gap between the two taps, in seconds. Default: 0.4.
obj.delay = 0.4

--- DoubleTapCmd.action
--- Variable
--- Function to run on a double-tap. Default: open Mission Control.
obj.action = function() hs.spaces.openMissionControl() end

--- DoubleTapCmd:start()
--- Method
--- Starts watching for double-taps.
function obj:start()
  self:stop()

  local types = hs.eventtap.event.types
  local lastFlags = {}
  local lastPress = 0
  local waiting = false  -- true after a first tap, until a second tap or a cancel

  self.flagsTap = hs.eventtap.new({types.flagsChanged}, function(event)
    local flags = event:getFlags()
    local now = hs.timer.secondsSinceEpoch()

    if flags.cmd and not lastFlags.cmd then
      if waiting and (now - lastPress) <= self.delay then
        waiting = false
        self.action()
      else
        waiting = true
        lastPress = now
      end
    end

    -- Another modifier means this is a shortcut, not a double-tap.
    if flags.alt or flags.shift or flags.ctrl or flags.fn then
      waiting = false
    end

    lastFlags = flags
    return false
  end):start()

  -- Cmd + another key is a shortcut too.
  self.keyTap = hs.eventtap.new({types.keyDown}, function(event)
    if event:getFlags().cmd then waiting = false end
    return false
  end):start()

  return self
end

--- DoubleTapCmd:stop()
--- Method
--- Stops watching for double-taps.
function obj:stop()
  if self.flagsTap then self.flagsTap:stop(); self.flagsTap = nil end
  if self.keyTap then self.keyTap:stop(); self.keyTap = nil end
  return self
end

return obj
