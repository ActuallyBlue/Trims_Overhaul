data modify storage blue:trims temp.stored_items set from storage blue:trims stored_items
data remove storage blue:trims stored_items
execute store result score #.link blue.id run data get storage blue:trims temp.stored_items[-1].player_id
execute as @e[scores={blue.tr.combat=200..},gamemode=!spectator,predicate=blue:shared/id_link,type=player,limit=1] at @s run function blue:tr/inv/item/return/create
execute unless score #.link blue.id matches -200600 run data modify storage blue:trims stored_items append from storage blue:trims temp.stored_items[-1]
data remove storage blue:trims temp.stored_items[-1]
execute if data storage blue:trims temp.stored_items[0] run function blue:tr/inv/item/return/iterate
data remove storage blue:trims temp.stored_items