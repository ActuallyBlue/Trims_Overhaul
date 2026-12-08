execute if entity @s[tag=!blue.tr.shaper] run return 0
execute at @s run particle item shaper_armor_trim_smithing_template ~ ~1 ~ 0.2 0.4 0.2 0.5 128 force
data modify storage blue:trims logs.append set value {trim:{"translate":"Shaper","color":"#8F8F8F"}}
data modify storage blue:trims temp.list set from storage blue:trims owners.shaper
tag @s remove blue.tr.shaper
function blue:tr/debug/revoke/z/main
data modify storage blue:trims owners.shaper set from storage blue:trims temp.list
execute if data storage blue:trims owners.shaper[{"translate":"gui.none"}] run scoreboard players set #.tr.shaper_completed blue.config 0
execute if data storage blue:trims owners.shaper[{"translate":"gui.none"}] run advancement revoke @a only blue:tr/display/shaper
clear @s shaper_armor_trim_smithing_template