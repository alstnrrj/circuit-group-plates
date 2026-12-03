-- Moves signage-plate subgroups into the circuit tab and renames the tab.
-- Works with either circuit-group mod (both are optional dependencies):
--   Schall Circuit Group for 2.1 -> item-group "circuit"
--   QuingKhaos' Circuitry Group  -> item-group "circuitry"
-- Runs in data-final-fixes so it wins over textplates/DisplayPlates.

local GROUP
for _, name in ipairs({"circuit", "circuitry"}) do
  if data.raw["item-group"][name] then GROUP = name break end
end

-- Subgroups moved into the tab, in display order (after the circuit mod's own a..f subgroups).
local SUBGROUPS = {
  "textplates",     -- Text Plates (+ Even More Text Plates)
  "display-plates", -- Display Plates Forked
}

if not GROUP then
  log("[circuit-group-plates] no circuit tab found (install Schall Circuit Group for 2.1 or QuingKhaos' Circuitry Group); nothing moved")
  return
end
local group = data.raw["item-group"][GROUP]

-- A prototype localised_name wins over every mod's locale files.
group.localised_name = {"item-group-name.circuit-group-plates-tab"}

-- Tab icon: advanced combinator with a text plate "A" standing behind it to the northeast (128 px + 64 px mipmap).
group.icons = nil
group.icon = "__circuit-group-plates__/graphics/circuit-signs-group.png"
group.icon_size = 128

for i, name in ipairs(SUBGROUPS) do
  local subgroup = data.raw["item-subgroup"][name]
  if subgroup then
    subgroup.group = GROUP
    subgroup.order = string.format("g-%02d", i)
  end
end
