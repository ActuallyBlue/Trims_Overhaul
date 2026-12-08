execute if entity @s[tag=!blue.tr.dune] run return 0
execute at @s run particle item dune_armor_trim_smithing_template ~ ~1 ~ 0.2 0.4 0.2 0.5 128 force
data modify storage blue:trims logs.append set value {trim:{"translate":"Dune","color":"#E7C547"}}
data modify storage blue:trims temp.list set from storage blue:trims owners.dune
tag @s remove blue.tr.dune
function blue:tr/debug/revoke/z/main
data modify storage blue:trims owners.dune set from storage blue:trims temp.list
execute if data storage blue:trims owners.dune[{"translate":"gui.none"}] run scoreboard players set #.tr.dune_completed blue.config 0
execute if data storage blue:trims owners.dune[{"translate":"gui.none"}] run advancement revoke @a only blue:tr/display/dune
clear @s dune_armor_trim_smithing_template