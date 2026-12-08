execute if entity @a[tag=blue.tr.current_tick,distance=..9,limit=1] run return fail
scoreboard players operation #.temp0 blue.misc = @a[tag=blue.tr.current_tick,limit=1] blue.tr.third_data
execute if score #.temp0 blue.misc matches 225 store success score #.temp0 blue.misc run damage @s 25 blue:tr/ballista by @a[tag=blue.tr.current_tick,limit=1]
execute if score #.temp0 blue.misc matches 200 store success score #.temp0 blue.misc run damage @s 21 blue:tr/ballista by @a[tag=blue.tr.current_tick,limit=1]
execute if score #.temp0 blue.misc matches 175 store success score #.temp0 blue.misc run damage @s 17 blue:tr/ballista by @a[tag=blue.tr.current_tick,limit=1]
execute if score #.temp0 blue.misc matches 150 store success score #.temp0 blue.misc run damage @s 13 blue:tr/ballista by @a[tag=blue.tr.current_tick,limit=1]
execute if score #.temp0 blue.misc matches 125 store success score #.temp0 blue.misc run damage @s 9 blue:tr/ballista by @a[tag=blue.tr.current_tick,limit=1]
execute unless score #.temp0 blue.misc matches 1 run return fail
execute if entity @s[type=#raiders] run scoreboard players add @a[tag=blue.tr.current_tick,limit=1] blue.tr.trophy_data 1
execute as @a[tag=blue.tr.current_tick,scores={blue.tr.trophy_data=8..},advancements={blue:tr/tags={snout_trophy=false}}] at @s run function blue:tr/effects/give_trophy
playsound block.anvil.land player @s ~ ~ ~ 0.5 1.75
particle crit ~ ~1 ~ 0.2 0.4 0.2 0.6 24
execute if predicate blue:shared/in_village run return fail
scoreboard players remove @a[tag=blue.tr.current_tick,scores={blue.tr.third_data=150..},limit=1] blue.tr.third_data 25
scoreboard players remove #.temp blue.misc 30