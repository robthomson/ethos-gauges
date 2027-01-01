-- gauges: a configurable gauge widget for FrSky Ethos.
-- Drop the widget into any screen slot, then pick a gauge style, a source and
-- a min/max range in its configuration page. Each slot keeps its own settings
-- (saved in the model through the widget's read/write handlers).
-- Docs: https://ethos-lua-doc.frsky-rc.com/

-- Loaded once, at load time (relative paths are fine here).
-- Keep loadfile private to this script and its modules.
local loadfile, compileNext = loadfile, function() end
if system.compile and os.stat then
  loadfile, compileNext = assert(loadfile("bytecode.lua"))("SCRIPTS:/gauges/")
end
local function withCompiler(wakeup)
  if not wakeup then return end
  return function(...)
    compileNext()
    return wakeup(...)
  end
end

local util = assert(loadfile("lib/util.lua"))()
local widget = assert(loadfile("widget.lua"))(util)

widget.wakeup = withCompiler(widget.wakeup)
local function init()
  system.registerWidget(widget)
end

return { init = init }
