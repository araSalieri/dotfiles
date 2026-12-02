local mainMod = "SUPER"
local noctCall = "noctalia msg "
local launchPrefix = "uwsm app -- "

-- Bind Screenshoot
hl.unbind(mainMod .. " + SHIFT + S")
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd(noctCall .. "screenshot-region"))

-- Bind Matrix
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd(launchPrefix .. TERMINAL .. " unimatrix -s 90"))

-- Bind Terminal to T
hl.unbind(mainMod .. " + T")
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(launchPrefix .. TERMINAL))

-- Rebind Browser
hl.unbind(mainMod .. " + W")
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd(launchPrefix .. BROWSER))

-- Rebind File Manager
hl.unbind(mainMod .. " + E")
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(launchPrefix .. FILE_MANAGER))

-- Unbind Fullscreen, Calculator
hl.unbind(mainMod .. " + D")
hl.unbind(mainMod .. " + C")

-- Bind Bar
hl.unbind(mainMod .. " + X")
hl.bind(mainMod .. " + X", hl.dsp.exec_cmd(noctCall .. "bar-toggle"))
hl.unbind(mainMod .. " + Z")
hl.bind(mainMod .. " + Z", hl.dsp.exec_cmd(noctCall .. "panel-toggle control-center"))

-- Bind Workspace move
for i = 1, NUM_WPM do
  local key = i % 10

  -- remove template absolute-focus binds (SUPER + ALT + key)
  hl.unbind(mainMod .. " + ALT + " .. key)

  -- remove template move-to-monitor binds (SUPER + SHIFT + key)
  hl.unbind(mainMod .. " + SHIFT + " .. key)

  -- add new bind to move workspace
  hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
  hl.bind(mainMod .. " + ALT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Bind Special Workspace
hl.unbind(mainMod .. " + S")
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("ara"))
hl.bind(mainMod .. " + ALT + S", hl.dsp.window.move({ workspace = "special:ara" }))

-- Gaming workspace (games) and Steam workspace (steam client)
hl.bind(mainMod .. " + G", hl.dsp.focus({ workspace = "name:gaming" }))
hl.bind(mainMod .. " + ALT + G", hl.dsp.window.move({ workspace = "name:gaming" }))
hl.bind(mainMod .. " + H", hl.dsp.focus({ workspace = "name:steam" }))
hl.bind(mainMod .. " + ALT + H", hl.dsp.window.move({ workspace = "name:steam" }))

-- Discord workspace
hl.bind(mainMod .. " + D", hl.dsp.focus({ workspace = "name:discord" }))
hl.bind(mainMod .. " + ALT + D", hl.dsp.window.move({ workspace = "name:discord" }))

-- Monitor focus/move, shifted off SHIFT+num (which is now absolute focus):
hl.bind(mainMod .. " + CONTROL + ALT + 1", hl.dsp.focus({ monitor = MONITOR1 }))
hl.bind(mainMod .. " + CONTROL + ALT + 2", hl.dsp.focus({ monitor = MONITOR2 }))
hl.bind(mainMod .. " + CONTROL + ALT + 3", hl.dsp.focus({ monitor = MONITOR3 }))
hl.unbind(mainMod .. " + SHIFT + CONTROL + 1")
hl.unbind(mainMod .. " + SHIFT + CONTROL + 2")
hl.unbind(mainMod .. " + SHIFT + CONTROL + 3")
hl.bind(mainMod .. " + SHIFT + CONTROL + 1", hl.dsp.window.move({ monitor = MONITOR1 }))
hl.bind(mainMod .. " + SHIFT + CONTROL + 2", hl.dsp.window.move({ monitor = MONITOR2 }))
hl.bind(mainMod .. " + SHIFT + CONTROL + 3", hl.dsp.window.move({ monitor = MONITOR3 }))

-- Scrolling
hl.unbind(mainMod .. " + period")
hl.bind(mainMod .. " + period", hl.dsp.layout("move +col"))
hl.bind(mainMod .. " + comma", hl.dsp.layout("move -col"))

hl.bind(mainMod .. " + equal", hl.dsp.layout("colresize +conf"))
hl.bind(mainMod .. " + minus", hl.dsp.layout("colresize -conf"))

hl.bind(mainMod .. " + bracketleft", hl.dsp.layout("consume_or_expel prev"))
hl.bind(mainMod .. " + bracketright", hl.dsp.layout("consume_or_expel next"))

hl.bind(mainMod .. " + SHIFT + comma", hl.dsp.layout("swapcol l"))
hl.bind(mainMod .. " + SHIFT + period", hl.dsp.layout("swapcol r"))

hl.unbind(mainMod .. " + P")
hl.bind(mainMod .. " + P", hl.dsp.layout("colresize +conf"))
