tp @s ~ ~ ~ ~18 ~
execute if score #.temp blue.misc matches 4..26 if score #.2 blue.misc matches 0 run function blue:tr/completion/z/raiser/sparkle
execute if score #.temp blue.misc matches 2 run return run data merge entity @s {start_interpolation:0,transformation:{scale:[1.8f,1.8f,1.8f]}}
execute if score #.temp blue.misc matches 12 run return run playsound entity.experience_orb.pickup player @a[distance=..40] ~ ~ ~ 2 0.8
execute if score #.temp blue.misc matches 23 run playsound block.amethyst_block.chime player @a[distance=..40] ~ ~ ~ 2.5 0.5
execute if score #.temp blue.misc matches 23 run playsound block.amethyst_block.chime player @a[distance=..40] ~ ~ ~ 2.5 0.5
execute if score #.temp blue.misc matches 23 run playsound block.amethyst_block.chime player @a[distance=..40] ~ ~ ~ 2.5 0.5
execute if score #.temp blue.misc matches 23 run return run playsound block.amethyst_block.chime player @a[distance=..40] ~ ~ ~ 2.5 0.5
execute if score #.temp blue.misc matches 28 run return run data merge entity @s {start_interpolation:0,transformation:{scale:[0.5f,0.5f,0.5f]}}
execute if score #.temp blue.misc matches 34.. run particle item{item:raiser_armor_trim_smithing_template} ~ ~ ~ 0.25 0.25 0.25 0.03 4 force
execute if score #.temp blue.misc matches 34.. facing entity @a[predicate=blue:shared/id_link,limit=1] eyes run tp @s ^ ^ ^0.75
execute unless score #.temp blue.misc matches 38.. run return fail
execute if score #.temp blue.misc matches 70 run tp @a[predicate=blue:shared/id_link,limit=1]
execute unless entity @a[predicate=blue:shared/id_link,distance=..2,limit=1] run return fail
execute as @a[predicate=blue:shared/id_link,limit=1] at @s positioned ~ ~1 ~ run function blue:tr/completion/z/raiser/end
kill