execute unless entity @s[tag=blue.tr.raiser] run return 0
data modify storage blue:trims logs.append.trim set value {"translate":"Raiser","color":"#95B623"}
data modify storage blue:trims temp.list set from storage blue:trims owners.raiser
function blue:tr/debug/revoke/z/main
data modify storage blue:trims owners.raiser set from storage blue:trims temp.list
execute if data storage blue:trims owners.raiser[{"translate":"gui.none"}] run scoreboard players set #.tr.raiser_completed blue.config 0
execute if data storage blue:trims owners.raiser[{"translate":"gui.none"}] run advancement revoke @a only blue:tr/display/raiser
clear @s raiser_armor_trim_smithing_template
tag @s remove blue.tr.raiser