execute if entity @s[tag=!blue.tr.host] run return 0
execute at @s run particle item host_armor_trim_smithing_template ~ ~1 ~ 0.2 0.4 0.2 0.5 128 force
data modify storage blue:trims logs.append set value {trim:{"translate":"Host","color":"#A34646"}}
data modify storage blue:trims temp.list set from storage blue:trims owners.host
tag @s remove blue.tr.host
function blue:tr/debug/revoke/z/main
data modify storage blue:trims owners.host set from storage blue:trims temp.list
execute if data storage blue:trims owners.host[{"translate":"gui.none"}] run scoreboard players set #.tr.host_completed blue.config 0
execute if data storage blue:trims owners.host[{"translate":"gui.none"}] run advancement revoke @a only blue:tr/display/host
clear @s host_armor_trim_smithing_template