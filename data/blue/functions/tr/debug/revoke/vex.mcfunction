execute if entity @s[tag=!blue.tr.vex] run return 0
execute at @s run particle item vex_armor_trim_smithing_template ~ ~1 ~ 0.2 0.4 0.2 0.5 128 force
data modify storage blue:trims logs.append set value {trim:{"translate":"Vex","color":"#CFC6A5"}}
data modify storage blue:trims temp.list set from storage blue:trims owners.vex
tag @s remove blue.tr.vex
function blue:tr/debug/revoke/z/main
data modify storage blue:trims owners.vex set from storage blue:trims temp.list
execute if data storage blue:trims owners.vex[{"translate":"gui.none"}] run scoreboard players set #.tr.vex_completed blue.config 0
execute if data storage blue:trims owners.vex[{"translate":"gui.none"}] run advancement revoke @a only blue:tr/display/vex
clear @s vex_armor_trim_smithing_template