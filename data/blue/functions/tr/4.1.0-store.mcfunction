data modify storage blue:trims stored_items append from entity @s Item
execute store result storage blue:trims stored_items[-1].player_id int 1 run scoreboard players get @s blue.id
kill