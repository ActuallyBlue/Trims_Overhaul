scoreboard players set #.temp blue.misc 0
data modify storage blue:trims temp.stored_items[-1].components merge value {}
function blue:tr/inv/item/return/modify with storage blue:trims temp.stored_items[-1]
execute if score #.temp blue.misc matches 0 run return fail
title @s actionbar {"translate":"blue.tr.item_returned","fallback":"A lost item has been returned to you","color":"gray","italic":true}
playsound entity.item.pickup player @s ~ ~ ~ 0.5 0.5
particle portal ~ ~1 ~ 0 0 0 0.4 16
schedule function blue:tr/inv/item/find_store 5s
scoreboard players set #.link blue.id -200600