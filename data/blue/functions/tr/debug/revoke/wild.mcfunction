execute if entity @s[tag=!blue.tr.wild] run return 0
execute at @s run particle item wild_armor_trim_smithing_template ~ ~1 ~ 0.2 0.4 0.2 0.5 128 force
data modify storage blue:trims logs.append set value {trim:{"translate":"Wild","color":"#00D529"}}
data modify storage blue:trims temp.list set from storage blue:trims owners.wild
tag @s remove blue.tr.wild
function blue:tr/debug/revoke/z/main
data modify storage blue:trims owners.wild set from storage blue:trims temp.list
execute if data storage blue:trims owners.wild[{"translate":"gui.none"}] run scoreboard players set #.tr.wild_completed blue.config 0
execute if data storage blue:trims owners.wild[{"translate":"gui.none"}] run advancement revoke @a only blue:tr/display/wild
clear @s wild_armor_trim_smithing_template