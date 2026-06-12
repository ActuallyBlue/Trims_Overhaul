execute unless predicate blue:shared/is_sneaking run playsound entity.allay.ambient_without_item player @a ~ ~ ~ 0.5 2
particle dust 0.81 0.78 0.65 1 ~ ~0.75 ~ 0.2 0.3 0 0 8
scoreboard players set @s blue.tr.fourth_data 30
tag @s remove blue.tr.vex.isolated