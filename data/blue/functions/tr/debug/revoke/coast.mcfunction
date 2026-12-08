execute if entity @s[tag=!blue.tr.coast] run return 0
execute at @s run particle item coast_armor_trim_smithing_template ~ ~1 ~ 0.2 0.4 0.2 0.5 128 force
data modify storage blue:trims logs.append set value {trim:{"translate":"Coast","color":"#C1C888"}}
data modify storage blue:trims temp.list set from storage blue:trims owners.coast
tag @s remove blue.tr.coast
function blue:tr/debug/revoke/z/main
data modify storage blue:trims owners.coast set from storage blue:trims temp.list
execute if data storage blue:trims owners.coast[{"translate":"gui.none"}] run scoreboard players set #.tr.coast_completed blue.config 0
execute if data storage blue:trims owners.coast[{"translate":"gui.none"}] run advancement revoke @a only blue:tr/display/coast
clear @s coast_armor_trim_smithing_template