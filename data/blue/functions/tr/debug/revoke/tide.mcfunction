execute if entity @s[tag=!blue.tr.tide] run return 0
execute at @s run particle item tide_armor_trim_smithing_template ~ ~1 ~ 0.2 0.4 0.2 0.5 128 force
data modify storage blue:trims logs.append set value {trim:{"translate":"Tide","color":"#199ADD"}}
data modify storage blue:trims temp.list set from storage blue:trims owners.tide
function blue:tr/debug/revoke/z/main
data modify storage blue:trims owners.tide set from storage blue:trims temp.list
execute if data storage blue:trims owners.tide[{"translate":"gui.none"}] run scoreboard players set #.tr.tide_completed blue.config 0
execute if data storage blue:trims owners.tide[{"translate":"gui.none"}] run advancement revoke @a only blue:tr/display/tide
clear @s tide_armor_trim_smithing_template
tag @s remove blue.tr.tide
function blue:tr/inv/force_update