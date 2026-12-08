scoreboard players add @s blue.tr.secondary_data 1
execute unless score @s blue.tr.secondary_data matches 10.. run effect give @s speed 1 1 true
execute if score @s blue.tr.secondary_data matches 10.. run effect give @s speed 1 2 true
execute if score @s blue.tr.secondary_data matches 20.. run schedule function blue:tr/effects/wayfinder/explorer/loop 1t
execute if score @s blue.tr.secondary_data matches 20.. run effect give @s speed 1 3 true
execute if score @s blue.tr.secondary_data matches 30.. run effect give @s speed 1 4 true
execute if score @s blue.tr.secondary_data matches 40.. run effect give @s speed 1 5 true
execute if score @s blue.tr.secondary_data matches 50.. run effect give @s speed 1 6 true
execute if score @s blue.tr.secondary_data matches 60.. run effect give @s speed 1 7 true
execute if score @s blue.tr.secondary_data matches 75.. run effect give @s speed 1 9
execute if score @s blue.tr.secondary_data matches 75.. run effect give @s jump_boost 1 1 true
execute unless predicate blue:r/40c unless dimension overworld unless dimension the_end unless dimension the_nether run scoreboard players add @s blue.tr.secondary_data 1
execute if predicate {"condition":"location_check","type":"location_check","predicate":{"structures":"trail_ruins"}} run scoreboard players add @s blue.tr.secondary_data 1