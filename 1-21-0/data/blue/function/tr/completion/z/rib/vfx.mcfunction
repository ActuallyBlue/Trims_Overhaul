tp @s ~ ~ ~ ~8 ~
execute if score #.temp blue.misc matches ..38 run particle lava ~ ~ ~ 0.2 0.2 0.2 0 1 force
execute if score #.temp blue.misc matches ..38 if score #.2 blue.misc matches 0 run particle flame ~ ~ ~ 0.65 0.65 0.65 0.1 4 force
execute if score #.temp blue.misc matches ..38 if score #.2 blue.misc matches 0 run particle soul_fire_flame ~ ~ ~ 0.65 0.65 0.65 0.1 3 force
execute if score #.temp blue.misc matches 39.. run particle soul_fire_flame ~ ~ ~ 0.3 0.3 0.3 0.01 2 force
execute if score #.temp blue.misc matches 39.. run particle flame ~ ~ ~ 0.3 0.3 0.3 0.05 3 force
execute if score #.temp blue.misc matches 39.. run particle smoke ~ ~ ~ 0.3 0.3 0.3 0.05 2 force
execute if score #.temp blue.misc matches 39.. run particle item{item:rib_armor_trim_smithing_template} ~ ~ ~ 0.2 0.2 0.2 0.05 3 force
execute if score #.temp blue.misc matches 2 run return run data merge entity @s {start_interpolation:0,transformation:{scale:[4,4,4]}}
execute if score #.temp blue.misc matches 8 run return run particle lava ~ ~ ~ 0.6 0.5 0.6 0 15
execute if score #.temp blue.misc matches 16 run return run particle lava ~ ~ ~ 0.6 0.5 0.6 0 15
execute if score #.temp blue.misc matches 38.. facing entity @a[predicate=blue:shared/id_link,limit=1] eyes run tp @s ^ ^ ^2
execute if score #.temp blue.misc matches 38 run playsound entity.blaze.shoot player @a[predicate=blue:shared/id_link,distance=20..,limit=1] ~ ~ ~ 1 1.3 1
execute if score #.temp blue.misc matches 38 run return run playsound entity.blaze.shoot player @a[distance=..40] ~ ~ ~ 2 1.3
execute if score #.temp blue.misc matches 40 run data merge entity @s {start_interpolation:0,transformation:{scale:[0.7f,0.7f,0.7f]},interpolation_duration:25}
execute unless score #.temp blue.misc matches 46.. run return fail
execute if score #.temp blue.misc matches 70 run tp @a[predicate=blue:shared/id_link,limit=1]
execute unless entity @a[predicate=blue:shared/id_link,distance=..3,limit=1] run return fail
execute as @a[predicate=blue:shared/id_link,limit=1] at @s run function blue:tr/completion/z/rib/end
kill