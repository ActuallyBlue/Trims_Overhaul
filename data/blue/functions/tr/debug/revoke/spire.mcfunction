execute unless entity @s[tag=blue.tr.spire] run return 0
data modify storage blue:trims logs.append.trim set value {"translate":"Spire","color":"#BE20C7"}
data modify storage blue:trims temp.list set from storage blue:trims owners.spire
function blue:tr/debug/revoke/z/main
data modify storage blue:trims owners.spire set from storage blue:trims temp.list
execute if data storage blue:trims owners.spire[{"translate":"gui.none"}] run scoreboard players set #.tr.spire_completed blue.config 0
execute if data storage blue:trims owners.spire[{"translate":"gui.none"}] run advancement revoke @a only blue:tr/display/spire
clear @s spire_armor_trim_smithing_template
tag @s remove blue.tr.spire