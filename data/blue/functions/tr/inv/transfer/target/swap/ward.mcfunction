tag @a[tag=blue.tr.transfer_user,limit=1] remove blue.tr.ward
tag @s add blue.tr.ward
function blue:shared/get_name
execute at @s[tag=blue.tr.transfer_target] run loot spawn ~ ~1 ~ loot blue:tr/ward
data modify storage blue:trims temp.list set from storage blue:trims owners.ward
function blue:tr/completion/z/list
execute as @a[tag=blue.tr.transfer_user,limit=1] run function blue:tr/debug/revoke/z/start_remove
data modify storage blue:trims owners.ward set from storage blue:trims temp.list
data modify storage blue:trims logs.append.trim set value {"translate":"Ward","color":"#5C70AE"}
function blue:tr/inv/transfer/target/swap/all
data remove storage blue:trims log.append.trim