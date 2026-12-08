execute if entity @s[tag=!blue.tr.silence] run return 0
execute at @s run particle item silence_armor_trim_smithing_template ~ ~1 ~ 0.2 0.4 0.2 0.5 128 force
data modify storage blue:trims logs.append set value {trim:{"translate":"Silence","color":"#3842Cf"}}
data modify storage blue:trims temp.list set from storage blue:trims owners.silence
tag @s remove blue.tr.silence
function blue:tr/debug/revoke/z/main
data modify storage blue:trims owners.silence set from storage blue:trims temp.list
execute if data storage blue:trims owners.silence[{"translate":"gui.none"}] run scoreboard players set #.tr.silence_completed blue.config 0
execute if data storage blue:trims owners.silence[{"translate":"gui.none"}] run advancement revoke @a only blue:tr/display/silence
clear @s silence_armor_trim_smithing_template