execute unless entity @s[tag=blue.tr.snout] run return 0
data modify storage blue:trims logs.append.trim set value {"translate":"Snout","color":"#F2B01A"}
data modify storage blue:trims temp.list set from storage blue:trims owners.snout
function blue:tr/debug/revoke/z/main
data modify storage blue:trims owners.snout set from storage blue:trims temp.list
execute if data storage blue:trims owners.snout[{"translate":"gui.none"}] run scoreboard players set #.tr.snout_completed blue.config 0
execute if data storage blue:trims owners.snout[{"translate":"gui.none"}] run advancement revoke @a only blue:tr/display/snout
clear @s snout_armor_trim_smithing_template
tag @s remove blue.tr.snout