tp @s @s
execute align y run tp ~ ~-20 ~
effect give @s slow_falling 1 0 true
effect give @s dolphins_grace 3 0 true
scoreboard players set #.temp0 blue.misc 0
execute if entity @s[advancements={blue:tr/tags={tide_trophy=false}}] positioned ~ ~-20 ~ store result score #.temp0 blue.misc if entity @e[distance=..9.5,type=!#blue:shared/peaceful,tag=blue.tr.tide_trophy,tag=!blue.tr.current_tick,limit=2]
execute if score #.temp0 blue.misc matches 2 at @s[advancements={blue:tr/tags={tide_trophy=false}}] run function blue:tr/effects/give_trophy
execute positioned ~ ~-20 ~ as @e[distance=..9,type=!#blue:shared/peaceful,tag=!blue.tr.current_tick] run damage @s 40 blue:tr/tidal by @a[tag=blue.tr.current_tick,distance=..48,limit=1]
particle dust_color_transition{from_color:[0f,0.1f,1f],scale:1.5,to_color:[0f,0.9f,1f]} ~ ~-19.6 ~ 4 0.4 4 0 400 force @s
particle dust_color_transition{from_color:[0f,0.1f,1f],scale:1.4,to_color:[0f,0.9f,1f]} ~ ~-19.6 ~ 4 0.4 4 0 300 force
particle dust_color_transition{from_color:[0f,0.1f,1f],scale:1.3,to_color:[0f,0.9f,1f]} ~ ~-19.6 ~ 4 0.4 4 0 800 normal @a[scores={blue.particles=1..}]
particle dust_color_transition{from_color:[0f,0.1f,1f],scale:1.7,to_color:[0f,0.9f,1f]} ~ ~-19.6 ~ 4 0.4 4 0 300 normal @a[scores={blue.particles=2..}]
particle fishing ~ ~-19.4 ~ 0 0 0 0.15 100 normal @a[scores={blue.particles=2..}]
particle fishing ~ ~-19.4 ~ 0 0 0 0.15 100
execute positioned ~ ~-19 ~ run playsound item.trident.thunder player @a[distance=..40] ~ ~ ~ 2 0.9
playsound item.trident.return player @a[distance=..128] ~ ~-19 ~ 3 0.5
playsound item.trident.return player @s ~ -128 ~ 0 0.5 1
particle enchanted_hit ~ ~-19 ~ 0.3 0.3 0.3 2.5 250 force @a[scores={blue.particles=1..}]
scoreboard players set @s blue.tr.secondary_cooldown 500
scoreboard players set @s blue.tr.primary_cooldown 40
scoreboard players remove @s blue.tr.third_data 1
execute if biome ~ ~ ~ #blue:shared/sandy if score @s blue.tr.third_data matches 1.. run scoreboard players remove @s blue.tr.third_data 1
execute if dimension the_nether if score @s blue.tr.third_data matches 1.. run scoreboard players remove @s blue.tr.third_data 1
scoreboard players set #.tide.cancel blue.misc 1
particle rain ~ ~-10 ~ 0.25 15 0.25 0 250 normal @a[scores={blue.particles=1..}]
particle rain ~ ~-10 ~ 0.25 15 0.25 0 300 force
fill ~5 ~-18 ~5 ~-5 ~-21 ~-5 air replace fire