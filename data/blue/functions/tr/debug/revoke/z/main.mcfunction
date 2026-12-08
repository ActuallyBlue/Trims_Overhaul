playsound block.beacon.deactivate player @a 0 -100 0 0 1.75 1
execute unless score #.temp blue.misc matches -6812 run tellraw @a [{"text":"- ","color":"dark_gray"},{"translate":"blue.tr.lost_trim","fallback":"%s has lost their ownership over %s","color":"gray","with":[{"selector":"@s"},{"storage":"blue:trims","nbt":"logs.append.trim.translate"}]}]
execute if score #.temp blue.misc matches -6812 run tellraw @s [{"text":"- ","color":"dark_gray"},{"translate":"blue.tr.relinquish.announce","fallback":"%s has relinquished their ownership over %s","color":"gray","with":[{"selector":"@s"},{"storage":"blue:trims","nbt":"logs.append.trim.translate"}]}]
execute unless score #.drop_temp blue.misc matches 1001 unless score #.temp blue.misc matches -6812 as @p run function blue:shared/get_name
execute unless score #.drop_temp blue.misc matches 1001 unless score #.temp blue.misc matches -6812 run data modify storage blue:trims logs.append.by set from storage blue:shared player_name
function blue:shared/get_name
execute if score #.drop_temp blue.misc matches 1001 run data modify storage blue:trims logs.append.hard set value true
execute if score #.temp blue.misc matches -6812 run data modify storage blue:trims logs.append.reli set value true
execute if score #.temp blue.misc matches -6812 run scoreboard players set #.temp Trims_Menu.BLUE -6813
data modify storage blue:trims logs.relinquishes append from storage blue:trims logs.append
data remove storage blue:trims logs.append
function blue:tr/debug/revoke/z/start_remove
function blue:tr/inv/force_update