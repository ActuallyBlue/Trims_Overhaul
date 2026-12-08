scoreboard players add @s blue.misc 1
kill @s[scores={blue.misc=46..}]
schedule function blue:tr/effects/snout/gamble/axe/loop 1t
execute if score @s blue.misc matches 2 run playsound block.anvil.destroy player @a[distance=..40] ~ ~ ~ 2 0.5
execute if score @s blue.misc matches 2 run data modify entity @s teleport_duration set value 20
execute if score @s blue.misc matches 3 run tp @s ^ ^ ^-0.75
execute if score @s blue.misc matches 3 run data merge entity @s {teleport_duration:5,start_interpolation:0,transformation:{scale:[9,10,9],translation:[0f,5f,0f],left_rotation:[0.18f,-0.68f,-0.18f,0.68f]}}
execute if score @s blue.misc matches 4 positioned ^ ^ ^-0.25 run particle wax_on ~ ~1.5 ~ 0.3 1 0.3 1 16
execute if score @s blue.misc matches 18 run particle wax_on ~ ~4 ~ 0.8 2 0.8 2 32
execute if score @s blue.misc matches 27 run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,0.8f,5f],left_rotation:[0.6f,-0.4f,-0.6f,0.4f]}}
execute if score @s blue.misc matches 29 run particle wax_on ^ ^-0.71 ^7.62 0.1 0 0.1 35 128 normal @a[scores={blue.particles=2..}]
execute if score @s blue.misc matches 29 run particle wax_on ^ ^-0.71 ^7.62 0.1 0 0.1 35 128
execute if score @s blue.misc matches 31 run particle flash ^ ^0.3 ^7.5
execute if score @s blue.misc matches 35 run data merge entity @s {start_interpolation:0,transformation:{scale:[0,0,0],translation:[0,0,0]},interpolation_duration:10}
execute unless score @s blue.misc matches 32 run return 0
scoreboard players operation #.link blue.id = @s blue.id
tag @a[scores={blue.tr.current_trim=10},predicate=blue:shared/id_link,limit=1] add blue.tr.current_tick
execute if entity @s[tag=blue.tr.debug.entity] run tag @a[predicate=blue:shared/id_link,limit=1] add blue.tr.current_tick
execute positioned ^ ^0.4 ^8.5 as @a[gamemode=!spectator,tag=!blue.tr.current_tick,distance=..10] run damage @s 55 blue:tr/greataxe by @a[tag=blue.tr.current_tick,limit=1]
execute positioned ^ ^0.4 ^8.5 as @e[type=!#blue:shared/no_ai,type=!player,distance=..10] run damage @s 55 blue:tr/greataxe by @a[tag=blue.tr.current_tick,limit=1]
tag @a[tag=blue.tr.current_tick,limit=1] remove blue.tr.current_tick
playsound entity.lightning_bolt.impact player @a[distance=..40] ^ ^0.3 ^7.5 2 0.8
playsound item.armor.equip_gold player @a[distance=..40] ^ ^0.3 ^7.5 2 0.5
playsound item.armor.equip_gold player @a[distance=..40] ^ ^0.3 ^7.5 2 0.5
particle wax_on ^ ^0.3 ^7.5 3 0.7 3 5 64 normal @a[scores={blue.particles=2..}]
particle wax_on ^ ^0.3 ^7.5 3 0.7 3 5 64
particle flash ^ ^0.3 ^7.5