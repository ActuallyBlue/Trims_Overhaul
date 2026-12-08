scoreboard players set #.tr.objective_type blue.config 1
scoreboard players set #.tr.objective_completion blue.config 3
scoreboard players set #.tr.trim_locator_bar blue.config 1
scoreboard players set #.tr.ownership_system blue.config 1
scoreboard players set #.tr.template_clearing blue.config 1
playsound block.bell.use player @s ~ ~ ~ 1 2
tellraw @s {"translate":"blue.preset_set","fallback":"Preset set to: %s","color":"gray","with":[{"translate":"blue.tr.preset.standard.name","fallback":"Standard (Recommended)","color":"dark_green"}]}
data modify storage blue:trims logs.append set value {pre:{"translate":"blue.tr.preset.standard.name","fallback":"Standard (Recommended)","color":"dark_green"}}
function blue:shared/get_name
data modify storage blue:trims logs.settings append from storage blue:trims logs.append
function blue:tr/debug/console/setting {msg:"applied Standard preset"}
advancement grant @a only blue:tr/has_template
execute as @a run function blue:tr/inv/force_update
execute as @a run function blue:tr/delayed/locator_bar
data modify storage blue:trims merge.item_data.PickupDelay set value 0s