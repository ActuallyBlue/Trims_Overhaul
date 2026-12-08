$data modify storage blue:trims logs.append set value {trim:$(log)}
$execute at @s run particle item{item:"$(trim)_armor_trim_smithing_template"} ~ ~1 ~ 0.2 0.4 0.2 0.5 128 force
playsound block.beacon.deactivate player @a 0 -100 0 0 1.75 1
execute unless score #.temp blue.misc matches -6812 run tellraw @a [{"text":"- ","color":"dark_gray"},{"translate":"blue.tr.lost_trim","fallback":"%s has lost their ownership over %s","color":"gray","with":[{"selector":"@s"},{"storage":"blue:trims","nbt":"logs.append.trim","interpret":true}]}]
execute if score #.temp blue.misc matches -6812 run tellraw @s [{"text":"- ","color":"dark_gray"},{"translate":"blue.tr.relinquish.announce","fallback":"%s has relinquished their ownership over %s","color":"gray","with":[{"selector":"@s"},{"storage":"blue:trims","nbt":"logs.append.trim","interpret":true}]}]
execute unless score #.drop_temp blue.misc matches 1001 unless score #.temp blue.misc matches -6812 as @p run function blue:shared/get_name
execute unless score #.drop_temp blue.misc matches 1001 unless score #.temp blue.misc matches -6812 run data modify storage blue:trims logs.append.by set from storage blue:shared player_name
function blue:shared/get_name
execute if score #.drop_temp blue.misc matches 1001 run data modify storage blue:trims logs.append.hard set value true
execute if score #.temp blue.misc matches -6812 run data modify storage blue:trims logs.append.reli set value true
execute if score #.temp blue.misc matches -6812 run scoreboard players set #.temp Trims_Menu.BLUE -6813
data modify storage blue:trims logs.relinquishes append from storage blue:trims logs.append
data remove storage blue:trims logs.append
$data modify storage blue:trims temp.list set from storage blue:trims owners.$(trim)
function blue:tr/debug/revoke/z/start_remove
$tag @s remove blue.tr.$(trim)
$data modify storage blue:trims owners.$(trim) set from storage blue:trims temp.list
$execute if data storage blue:trims temp.list[{"translate":"gui.none"}] run scoreboard players set #.tr.$(trim)_completed blue.config 0
$execute if data storage blue:trims temp.list[{"translate":"gui.none"}] run advancement revoke @a only blue:tr/display/$(trim)
$execute at @s[tag=blue.tr.trim.$(trim)] run function blue:tr/inv/untrim/direct
$execute at @s as @e[type=item,distance=..4] if items entity @s contents $(trim)_armor_trim_smithing_template run kill
$clear @s $(trim)_armor_trim_smithing_template
function blue:tr/inv/force_update
$execute unless items entity @s enderchest.* *[trim~{pattern:$(trim)}] unless items entity @s enderchest.* $(trim)_armor_trim_smithing_template run return fail
$function blue:tr/debug/revoke/z/enderchest {trim:"$(trim)"}