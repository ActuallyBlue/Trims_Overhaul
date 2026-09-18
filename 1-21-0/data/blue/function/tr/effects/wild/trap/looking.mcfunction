scoreboard players set #.temp blue.misc 0
execute positioned ^ ^ ^1 store success score #.temp blue.misc run tp @e[tag=blue.tr.wild.sting_hitbox,predicate=blue:shared/id_link,limit=1,type=interaction] ~ ~-0.15 ~
execute if score #.temp blue.misc matches 0 positioned ^ ^ ^1 positioned ~ ~-0.15 ~ summon interaction run function blue:tr/effects/wild/trap/spawn_interaction
scoreboard players set #.temp blue.misc -1
execute positioned ^ ^ ^1 as @e[tag=blue.tr.wild.sting_hitbox,predicate=blue:shared/id_link,distance=..5,nbt={interaction:{}},limit=1,type=interaction] on target if entity @s[tag=blue.tr.current_tick] run scoreboard players set #.temp blue.misc -2332
execute unless score #.temp blue.misc matches -2332 run return run tag @s add blue.tr.wild.looking
scoreboard players reset #.temp blue.misc
tag @s remove blue.tr.wild.looking
kill @e[tag=blue.tr.wild.sting_hitbox,predicate=blue:shared/id_link,distance=..24,type=interaction]
scoreboard players reset #.temp0 blue.misc
execute as @e[tag=blue.tr.wild.trap,predicate=blue:shared/id_link,sort=nearest,type=marker] unless score #.temp0 blue.misc matches -10 at @s facing entity @a[tag=blue.tr.current_tick,limit=1] feet positioned ^ ^ ^1 rotated as @a[tag=blue.tr.current_tick,limit=1] positioned ^ ^ ^1 at @s[distance=..0.1] positioned ~ ~1.25 ~ run return run function blue:tr/effects/wild/trap/sting