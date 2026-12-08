execute if score #.temp blue.misc matches 0 positioned 0.0 0 0.0 positioned ^ ^ ^1.1 summon marker run function blue:shared/shootfacing
execute if score #.temp blue.misc matches 1 positioned 0.0 0 0.0 positioned ^ ^ ^2.1 summon marker run function blue:shared/shootfacing
execute if score #.temp blue.misc matches 1 run schedule function blue:tr/effects/coast/harpoon/remove_tag 2s
execute if score #.temp blue.misc matches 1 run tag @s add blue.tr.coast.trophy
data modify entity @s Motion set from storage blue:shared Pos
execute store result score #.temp blue.misc run data get entity @s Health
execute unless score #.temp blue.misc matches ..8 run return fail
damage @s 40 blue:tr/pufferfish by @a[tag=blue.tr.current_tick,limit=1]
tag @a[tag=blue.tr.current_tick,limit=1] add blue.tr.coast.propel