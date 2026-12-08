execute if score @s blue.tr.secondary_data matches 1.. run effect give @s weakness 7 9
function blue:tr/inv/unequip/scores
tag @s remove blue.tr.trim.snout
scoreboard players operation #.link blue.id = @s blue.id
kill @e[tag=blue.tr.gamble.display,predicate=blue:shared/id_link,type=text_display]
execute as @e[tag=blue.tr.gamble.item,predicate=blue:shared/id_link,type=item] run data merge entity @s {PickupDelay:10s,Age:400,Health:5s}
execute as @e[tag=blue.tr.gamble.item,predicate=blue:shared/id_link,type=item] on passengers run kill @s[type=text_display]
tag @e[tag=blue.tr.gamble.ground,predicate=blue:shared/id_link,type=item] remove blue.tr.gamble.ground
tag @e[tag=blue.tr.gamble.item,predicate=blue:shared/id_link,type=item] remove blue.tr.gamble.item