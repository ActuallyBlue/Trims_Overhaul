execute if entity @s[tag=!blue.tr.sentry] run return 0
execute at @s run particle item sentry_armor_trim_smithing_template ~ ~1 ~ 0.2 0.4 0.2 0.5 128 force
data modify storage blue:trims logs.append set value {trim:{"translate":"Sentry","color":"#4B885B"}}
data modify storage blue:trims temp.list set from storage blue:trims owners.sentry
tag @s remove blue.tr.sentry
function blue:tr/debug/revoke/z/main
data modify storage blue:trims owners.sentry set from storage blue:trims temp.list
execute if data storage blue:trims owners.sentry[{"translate":"gui.none"}] run scoreboard players set #.tr.sentry_completed blue.config 0
execute if data storage blue:trims owners.sentry[{"translate":"gui.none"}] run advancement revoke @a only blue:tr/display/sentry
clear @s sentry_armor_trim_smithing_template