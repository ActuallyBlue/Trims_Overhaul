scoreboard players set @s blue.tr.primary_cooldown 120
execute if score @s blue.tr.primary_data matches ..48 run return run scoreboard players reset @s blue.tr.primary_data
scoreboard players reset @s blue.tr.primary_data
playsound block.moss.break player @a[distance=..20] ~ ~ ~ 1 1
playsound block.moss.break player @a[distance=..20] ~ ~ ~ 1 1
stopsound @a[distance=..40] block block.candle.extinguish
playsound block.candle.extinguish block @a[distance=..40] ~ ~ ~ 2 0.9
playsound block.candle.extinguish block @a[distance=..40] ~ ~ ~ 2 0.9