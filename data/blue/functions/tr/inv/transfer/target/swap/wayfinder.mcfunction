tag @a[tag=blue.tr.transfer_user,limit=1] remove blue.tr.wayfinder
tag @s add blue.tr.wayfinder
function blue:shared/get_name
execute at @s[tag=blue.tr.transfer_target] run loot spawn ~ ~1 ~ loot blue:tr/wayfinder
data modify storage blue:trims temp.list set from storage blue:trims owners.wayfinder
function blue:tr/completion/z/list
execute as @a[tag=blue.tr.transfer_user,limit=1] run function blue:tr/debug/revoke/z/start_remove
data modify storage blue:trims owners.wayfinder set from storage blue:trims temp.list
data modify storage blue:trims logs.append.trim set value {"translate":"Wayfinder","color":"#F1FFC8"}
function blue:tr/inv/transfer/target/swap/all
data remove storage blue:trims log.append.trim