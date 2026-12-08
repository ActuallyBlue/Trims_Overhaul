summon item ~ ~1 ~ {Item:{id:blue_dye,Count:1b},Tags:["blue.tr.checked","blue.tr.return","blue.tr.modify"],Motion:[0d,0.1d,0d],Age:-32768,Health:32767s,PickupDelay:0s,Invulnerable:1b}
execute as @e[tag=blue.tr.modify,type=item,limit=1] run function blue:tr/inv/item/return/modify
title @s actionbar {"translate":"blue.tr.item_returned","fallback":"A lost item has been returned to you","color":"gray","italic":true}
stopsound @s player entity.item.pickup
playsound entity.item.pickup player @s ~ ~ ~ 0.5 0.5
particle portal ~ ~1 ~ 0 0 0 0.4 16
schedule function blue:tr/inv/item/find_store 5s
scoreboard players set #.link blue.id -200600