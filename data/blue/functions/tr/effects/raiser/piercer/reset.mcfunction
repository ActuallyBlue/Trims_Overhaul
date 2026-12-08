scoreboard players set @s blue.tr.primary_cooldown 120
execute if score @s blue.tr.primary_data matches 48.. run playsound block.moss.break player @a[distance=..20] ~ ~ ~ 1 1
execute if score @s blue.tr.primary_data matches 48.. run playsound block.moss.break player @a[distance=..20] ~ ~ ~ 1 1
execute if score @s blue.tr.primary_data matches 48.. run stopsound @a[distance=..40] block block.candle.extinguish
execute if score @s blue.tr.primary_data matches 48.. run playsound block.candle.extinguish block @a[distance=..40] ~ ~ ~ 2 0.9
execute if score @s blue.tr.primary_data matches 48.. run playsound block.candle.extinguish block @a[distance=..40] ~ ~ ~ 2 0.9
scoreboard players reset @s blue.tr.primary_data