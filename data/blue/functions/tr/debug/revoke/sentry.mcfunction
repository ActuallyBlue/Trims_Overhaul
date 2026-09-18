execute unless entity @s[tag=blue.tr.sentry] run return 0
data modify storage blue:trims logs.append.trim set value {"translate":"Sentry","color":"#4B885B"}
data modify storage blue:trims temp.list set from storage blue:trims owners.sentry
function blue:tr/debug/revoke/z/main
data modify storage blue:trims owners.sentry set from storage blue:trims temp.list
execute if data storage blue:trims owners.sentry[{"translate":"gui.none"}] run scoreboard players set #.tr.sentry_completed blue.config 0
execute if data storage blue:trims owners.sentry[{"translate":"gui.none"}] run advancement revoke @a only blue:tr/display/sentry
clear @s sentry_armor_trim_smithing_template
tag @s remove blue.tr.sentry