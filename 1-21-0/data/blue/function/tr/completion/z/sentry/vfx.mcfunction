execute if score #.temp blue.misc matches 2..24 positioned as @e[tag=blue.tr.completion.sentry.arrow,predicate=blue:shared/id_link,distance=..60,type=arrow] run particle crit ~ ~ ~ 0 0 0 0.02 3
execute if score #.temp blue.misc matches 8 run return run playsound entity.firework_rocket.launch player @a[distance=..32] ~ ~ ~ 1.5 1.4
execute if score #.temp blue.misc matches 18 run return run data merge entity @s {start_interpolation:0,transformation:{scale:[3.2f,3.2f,3.2f]}}
execute if score #.temp blue.misc matches 24 positioned as @e[tag=blue.tr.completion.sentry.arrow,predicate=blue:shared/id_link,distance=..60,type=arrow] run particle poof ~ ~ ~ 0.2 0.2 0.2 0.05 5
execute if score #.temp blue.misc matches 24 run return run kill @e[tag=blue.tr.completion.sentry.arrow,predicate=blue:shared/id_link,type=arrow]
execute if score #.temp blue.misc matches 34 run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{left_rotation:[0f,0f,0.24f,0.97f]}}
execute if score #.temp blue.misc matches 34 run playsound block.bell.use player @a[distance=..50] ~ ~ ~ 2.5 0.8
execute if score #.temp blue.misc matches 34 run return run function blue:tr/completion/z/sentry/toll
execute if score #.temp blue.misc matches 44 run data merge entity @s {start_interpolation:0,transformation:{left_rotation:[0f,0f,-0.24f,0.97f]}}
execute if score #.temp blue.misc matches 44 run playsound block.bell.use player @a[distance=..50] ~ ~ ~ 2.5 0.9
execute if score #.temp blue.misc matches 44 run return run function blue:tr/completion/z/sentry/toll
execute if score #.temp blue.misc matches 54 run data merge entity @s {start_interpolation:0,transformation:{left_rotation:[0f,0f,0.24f,0.97f]}}
execute if score #.temp blue.misc matches 54 run playsound block.bell.use player @a[distance=..50] ~ ~ ~ 2.5 1
execute if score #.temp blue.misc matches 54 run function blue:tr/completion/z/sentry/toll
execute if score #.temp blue.misc matches 54 run playsound block.bell.resonate player @a[distance=..128] ~ ~ ~ 5 2
execute if score #.temp blue.misc matches 54 run return run playsound block.bell.resonate player @a[distance=..128] ~ ~ ~ 5 2
execute if score #.temp blue.misc matches 64 run return run data merge entity @s {start_interpolation:0,transformation:{left_rotation:[0,0,0,1]}}
execute if score #.temp blue.misc matches 68 run function blue:tr/completion/z/sentry/break
execute if score #.temp blue.misc matches 70 as @a[predicate=blue:shared/id_link,limit=1] run function blue:tr/completion/sentry
execute if score #.temp blue.misc matches 70 run return run data merge entity @s {start_interpolation:0,transformation:{scale:[0,0,0]}}
execute if score #.temp blue.misc matches 72 run return run function blue:tr/completion/z/sentry/wave
execute if score #.temp blue.misc matches 77 run return run function blue:tr/completion/z/sentry/wave
execute if score #.temp blue.misc matches 78.. run kill @e[tag=blue.tr.completion.sentry,predicate=blue:shared/id_link]