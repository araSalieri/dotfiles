-- noctalia garnet: secondary gold #c8962a for the special workspace, terminal blue #4a7fb5 for steam, purple #9b59b6 for the discord workspace (not in the palette)
hl.window_rule({ match = { workspace = "special:ara" }, border_color = { colors = { "rgba(200, 150, 42, 1)" } } })

hl.window_rule({ match = { class = "^(steam)$" }, workspace = "name:steam", border_color = { colors = { "rgba(74, 127, 181, 1)" } } })

-- Steam dropdown menus are floating windows; undo the stock "center all floats" rule so they open under their button
hl.window_rule({ match = { class = "^(steam)$", float = true }, center = false })

hl.workspace_rule({ workspace = "name:steam", monitor = PRIMARY_MONITOR })

hl.window_rule({ match = { class = "^(discord)$" }, workspace = "name:discord" })
hl.window_rule({ match = { workspace = "name:discord" }, border_color = { colors = { "rgba(155, 89, 182, 1)" } } })
hl.workspace_rule({ workspace = "name:discord", monitor = PRIMARY_MONITOR })
