execute if score #.temp blue.misc matches 2 run data merge entity @s {start_interpolation:0,transformation:{scale:[3.2f,3.2f,3.2f]}}
execute unless score #.temp blue.misc matches 2 run data merge entity @s {start_interpolation:0,transformation:{scale:[1.5f,1.5f,1.5f]}}
execute if score #.temp blue.misc matches 2 run playsound item.lodestone_compass.lock player @a[distance=..40] ~ ~ ~ 2 1
execute if score #.temp blue.misc matches 2 run return run playsound block.amethyst_block.chime player @a[distance=..40] ~ ~ ~ 2 0.8
execute if score #.temp blue.misc matches 7 run playsound block.note_block.chime player @a[distance=..40] ~ ~ ~ 2 1
execute if score #.temp blue.misc matches 7 run return run particle item{item:compass} ~ ~ ~ 0.4 0.4 0.4 0.05 12
execute if score #.temp blue.misc matches 11 run playsound block.note_block.chime player @a[distance=..40] ~ ~ ~ 2 1.2
execute if score #.temp blue.misc matches 11 run return run particle item{item:fishing_rod} ~ ~ ~ 0.4 0.4 0.4 0.05 12
execute if score #.temp blue.misc matches 15 run playsound block.note_block.chime player @a[distance=..40] ~ ~ ~ 2 1.4
execute if score #.temp blue.misc matches 15 run particle item{item:clock} ~ ~ ~ 0.4 0.4 0.4 0.05 12