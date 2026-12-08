particle white_ash ~ ~2.5 ~ 2.5 1.5 2.5 0 7
execute if score #.temp blue.misc matches 2 run tp @s ~ ~2 ~
execute if score #.temp blue.misc matches 2 run return run data merge entity @s {start_interpolation:0,transformation:{scale:[1.4f,1.4f,1.4f]}}
execute if score #.temp blue.misc matches 16 run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{scale:[2.4f,2.4f,2.4f]}}
execute if score #.temp blue.misc matches 16 run return run function blue:tr/completion/z/coast/pulse
execute if score #.temp blue.misc matches 19 run return run data merge entity @s {start_interpolation:0,transformation:{scale:[1.5f,1.5f,1.5f]}}
execute if score #.temp blue.misc matches 26 run return run function blue:tr/completion/z/coast/pulse
execute if score #.temp blue.misc matches 29 run return run data merge entity @s {start_interpolation:0,transformation:{scale:[1.5f,1.5f,1.5f]}}
execute if score #.temp blue.misc matches 30 positioned as @a[predicate=blue:shared/id_link,distance=..32,limit=1] run return run particle nautilus ~ ~2 ~ 0.1 0.2 0.1 4 128 force
execute if score #.temp blue.misc matches 36 run return run function blue:tr/completion/z/coast/pulse
execute if score #.temp blue.misc matches 39 run return run data merge entity @s {start_interpolation:0,transformation:{scale:[1.5f,1.5f,1.5f]}}
execute if score #.temp blue.misc matches 46 run return run function blue:tr/completion/z/coast/pulse
execute if score #.temp blue.misc matches 49 run return run data merge entity @s {start_interpolation:0,transformation:{scale:[1.5f,1.5f,1.5f]}}
execute if score #.temp blue.misc matches 56 run return run function blue:tr/completion/z/coast/pulse
execute if score #.temp blue.misc matches 59 run return run data merge entity @s {start_interpolation:0,transformation:{scale:[1.5f,1.5f,1.5f]}}
execute if score #.temp blue.misc matches 68 run return run data merge entity @s {start_interpolation:0,transformation:{scale:[8,8,8]}}
execute if score #.temp blue.misc matches 69 run particle item{item:heart_of_the_sea} ~ ~ ~ 0.3 0.3 0.3 0.4 256 force
execute if score #.temp blue.misc matches 69 run return run particle item{item:heart_of_the_sea} ~ ~ ~ 0.3 0.3 0.3 0.2 128 force
execute unless score #.temp blue.misc matches 70.. run return fail
execute positioned as @a[predicate=blue:shared/id_link,distance=..32,limit=1] positioned ~ ~1 ~ run function blue:tr/completion/z/coast/pulse
execute positioned as @a[predicate=blue:shared/id_link,distance=..32,limit=1] positioned ~ ~1 ~ run function blue:tr/completion/z/coast/pulse
execute as @a[predicate=blue:shared/id_link,limit=1] run function blue:tr/completion/coast
playsound item.brush.brushing.sand.complete player @a[distance=..40] ~ ~ ~ 2 0.6
playsound block.conduit.deactivate player @a[distance=..40] ~ ~ ~ 2 1
playsound block.conduit.deactivate player @a[distance=..40] ~ ~ ~ 2 1
playsound entity.generic.splash player @a[distance=..40] ~ ~ ~ 2 0.8
particle bubble_pop ~ ~ ~ 0.3 0.3 0.3 4 256
particle white_ash ~ ~1 ~ 3 2 3 0 160
particle splash ~ ~ ~ 2 1.5 2 1 280 force
kill