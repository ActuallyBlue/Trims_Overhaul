execute if entity @s[tag=!blue.tr.rib] run return 0
execute at @s run particle item rib_armor_trim_smithing_template ~ ~1 ~ 0.2 0.4 0.2 0.5 128 force
data modify storage blue:trims logs.append set value {trim:{"translate":"Rib","color":"#E6484B"}}
data modify storage blue:trims temp.list set from storage blue:trims owners.rib
tag @s remove blue.tr.rib
function blue:tr/debug/revoke/z/main
data modify storage blue:trims owners.rib set from storage blue:trims temp.list
execute if data storage blue:trims owners.rib[{"translate":"gui.none"}] run scoreboard players set #.tr.rib_completed blue.config 0
execute if data storage blue:trims owners.rib[{"translate":"gui.none"}] run advancement revoke @a only blue:tr/display/rib
clear @s rib_armor_trim_smithing_template