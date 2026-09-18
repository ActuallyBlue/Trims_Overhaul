execute unless entity @s[tag=blue.tr.wayfinder] run return 0
data modify storage blue:trims logs.append.trim set value {"translate":"Wayfinder","color":"#F1FFC8"}
data modify storage blue:trims temp.list set from storage blue:trims owners.wayfinder
function blue:tr/debug/revoke/z/main
data modify storage blue:trims owners.wayfinder set from storage blue:trims temp.list
execute if data storage blue:trims owners.wayfinder[{"translate":"gui.none"}] run scoreboard players set #.tr.wayfinder_completed blue.config 0
execute if data storage blue:trims owners.wayfinder[{"translate":"gui.none"}] run advancement revoke @a only blue:tr/display/wayfinder
clear @s wayfinder_armor_trim_smithing_template
tag @s remove blue.tr.wayfinder