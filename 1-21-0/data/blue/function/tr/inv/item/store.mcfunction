data modify storage blue:trims stored_items append from entity @s Item
execute on origin store result storage blue:trims stored_items[-1].player_id int 1 run scoreboard players get @s blue.id
execute unless data storage blue:trims stored_items[-1].player_id store result storage blue:trims stored_items[-1].player_id int 1 run scoreboard players get @p blue.id
kill