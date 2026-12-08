particle falling_dust{block_state:tube_coral_block} ~ ~ ~ 1.5 1 1.5 0 32
particle item{item:"heart_of_the_sea"} ~ ~ ~ 0.2 0.2 0.2 0.3 48 force
execute if score #.temp blue.misc matches 26 run data merge entity @s {start_interpolation:0,transformation:{scale:[2.6f,2.6f,2.6f]}}
execute if score #.temp blue.misc matches 36 run data merge entity @s {start_interpolation:0,transformation:{scale:[2.8f,2.8f,2.8f]}}
execute if score #.temp blue.misc matches 46 run data merge entity @s {start_interpolation:0,transformation:{scale:[3.0f,3.0f,3.0f]}}
execute if score #.temp blue.misc matches 56 run data merge entity @s {start_interpolation:0,transformation:{scale:[3.2f,3.2f,3.2f]}}
execute if score #.temp blue.misc matches 16 run playsound block.conduit.ambient player @a[distance=..40] ~ ~ ~ 2 0.8
execute if score #.temp blue.misc matches 26 run playsound block.conduit.ambient player @a[distance=..40] ~ ~ ~ 2 0.9
execute if score #.temp blue.misc matches 36 run playsound block.conduit.ambient player @a[distance=..40] ~ ~ ~ 2 1
execute if score #.temp blue.misc matches 46 run playsound block.conduit.ambient player @a[distance=..40] ~ ~ ~ 2 1.1
execute if score #.temp blue.misc matches 56 run playsound block.conduit.ambient player @a[distance=..40] ~ ~ ~ 2 1.1
execute if score #.temp blue.misc matches 66 run playsound block.conduit.ambient player @a[distance=..40] ~ ~ ~ 2 1.1