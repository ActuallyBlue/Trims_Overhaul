execute unless entity @s[tag=blue.tr.ward] run return 0
data modify storage blue:trims logs.append.trim set value {"translate":"Ward","color":"#5C70AE"}
data modify storage blue:trims temp.list set from storage blue:trims owners.ward
function blue:tr/debug/revoke/z/main
data modify storage blue:trims owners.ward set from storage blue:trims temp.list
execute if data storage blue:trims owners.ward[{"translate":"gui.none"}] run scoreboard players set #.tr.ward_completed blue.config 0
execute if data storage blue:trims owners.ward[{"translate":"gui.none"}] run advancement revoke @a only blue:tr/display/ward
clear @s ward_armor_trim_smithing_template
tag @s remove blue.tr.ward