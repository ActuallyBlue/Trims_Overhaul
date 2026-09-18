tag @a[tag=blue.tr.transfer_user,limit=1] remove blue.tr.rib
tag @s add blue.tr.rib
function blue:shared/get_name
execute at @s[tag=blue.tr.transfer_target] run loot spawn ~ ~1 ~ loot blue:tr/rib
data modify storage blue:trims temp.list set from storage blue:trims owners.rib
function blue:tr/completion/z/list
execute as @a[tag=blue.tr.transfer_user,limit=1] run function blue:tr/debug/revoke/z/start_remove
data modify storage blue:trims owners.rib set from storage blue:trims temp.list
data modify storage blue:trims logs.append.trim set value {"translate":"Rib","color":"#E6484B"}
function blue:tr/inv/transfer/target/swap/all
data remove storage blue:trims log.append.trim