execute if predicate blue:shared/is_sneaking unless score @s blue.tr.primary_data matches -2.. run function blue:tr/effects/vex/lunge/display
execute unless score @s blue.tr.primary_data matches -158 run return fail
scoreboard players set @s[scores={blue.tr.trophy_data=3..}] blue.tr.primary_data -2
scoreboard players reset @s blue.tr.trophy_data