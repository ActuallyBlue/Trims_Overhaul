execute if entity @s[tag=!blue.tr.spire] run return 0
execute at @s run particle item spire_armor_trim_smithing_template ~ ~1 ~ 0.2 0.4 0.2 0.5 128 force
data modify storage blue:trims logs.append set value {trim:{"translate":"Spire","color":"#BE20C7"}}
data modify storage blue:trims temp.list set from storage blue:trims owners.spire
tag @s remove blue.tr.spire
function blue:tr/debug/revoke/z/main
data modify storage blue:trims owners.spire set from storage blue:trims temp.list
execute if data storage blue:trims owners.spire[{"translate":"gui.none"}] run scoreboard players set #.tr.spire_completed blue.config 0
execute if data storage blue:trims owners.spire[{"translate":"gui.none"}] run advancement revoke @a only blue:tr/display/spire
clear @s spire_armor_trim_smithing_template