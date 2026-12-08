tp @s ~ ~ ~ ~10 ~
particle happy_villager ~ ~1.5 ~ 3 1.5 3 0 3
execute if score #.temp blue.misc matches 2..9 run particle heart ^4.5 ^1.2 ^
execute if score #.temp blue.misc matches 2..9 run particle heart ^-4.5 ^1.2 ^
execute if score #.temp blue.misc matches 2..9 run particle heart ^ ^1.2 ^4.5
execute if score #.temp blue.misc matches 2..9 run particle heart ^ ^1.2 ^-4.5
execute if score #.temp blue.misc matches 10..17 run particle heart ^3 ^1.2 ^
execute if score #.temp blue.misc matches 10..17 run particle heart ^-3 ^1.2 ^ 0 0 0 0 1 force
execute if score #.temp blue.misc matches 10..17 run particle heart ^ ^1.2 ^3
execute if score #.temp blue.misc matches 10..17 run particle heart ^ ^1.2 ^-3 0 0 0 0 1 force
execute if score #.temp blue.misc matches 18..24 run particle heart ^1.6 ^1.2 ^
execute if score #.temp blue.misc matches 18..24 run particle heart ^-1.6 ^1.2 ^ 0 0 0 0 1 force
execute if score #.temp blue.misc matches 18..24 run particle heart ^ ^1.2 ^1.6
execute if score #.temp blue.misc matches 18..24 run particle heart ^ ^1.2 ^-1.6 0 0 0 0 1 force
execute if score #.temp blue.misc matches 6 run return run playsound block.amethyst_block.chime player @a[distance=..40] ~ ~ ~ 2 0.8
execute if score #.temp blue.misc matches 14 run return run playsound block.amethyst_block.chime player @a[distance=..40] ~ ~ ~ 2 1.1
execute if score #.temp blue.misc matches 20 run return run playsound entity.evoker.cast_spell player @a[distance=..40] ~ ~ ~ 2 1.5
execute if score #.temp blue.misc matches 24 run return run function blue:tr/completion/z/host/burst
execute unless score #.temp blue.misc matches 28.. run return fail
execute as @a[predicate=blue:shared/id_link,limit=1] run function blue:tr/completion/host
kill