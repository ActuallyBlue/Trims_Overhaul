tellraw @a [{"text":"- ","color":"dark_gray"},{"translate":"blue.tr.lost_trim","fallback":"%s has lost their ownership over %s","color":"gray","with":[{"selector":"@s"},{"storage":"blue:trims","nbt":"logs.append.trim.translate"}]}]
playsound block.beacon.deactivate player @a 0 0 0 0 1.75 1
execute as @p run function blue:shared/get_name
data modify storage blue:trims logs.append.by set from storage blue:shared player_name
function blue:shared/get_name
data modify storage blue:trims logs.completion append from storage blue:trims logs.append
data remove storage blue:trims logs.append.by
function blue:tr/debug/revoke/z/start_remove