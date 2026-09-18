execute unless entity @s[tag=blue.tr.eye] run return 0
data modify storage blue:trims logs.append.trim set value {"translate":"Eye","color":"#1F8A46"}
data modify storage blue:trims temp.list set from storage blue:trims owners.eye
function blue:tr/debug/revoke/z/main
data modify storage blue:trims owners.eye set from storage blue:trims temp.list
execute if data storage blue:trims owners.eye[{"translate":"gui.none"}] run scoreboard players set #.tr.eye_completed blue.config 0
execute if data storage blue:trims owners.eye[{"translate":"gui.none"}] run advancement revoke @a only blue:tr/display/eye
clear @s eye_armor_trim_smithing_template
tag @s remove blue.tr.eye