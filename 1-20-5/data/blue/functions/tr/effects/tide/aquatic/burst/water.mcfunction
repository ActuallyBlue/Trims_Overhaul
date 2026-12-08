execute unless entity @s[type=trident] as @e[distance=..6.5,type=!#blue:shared/peaceful,tag=!blue.tr.current_tick] run damage @s 12.25 blue:tr/tidal by @a[tag=blue.tr.current_tick,limit=1]
execute if entity @s[type=trident] run summon marker ~ ~ ~ {UUID:[I;-1318907857,100,0,1]}
execute if entity @s[type=trident] as @e[distance=..6.5,type=!#blue:shared/peaceful,tag=!blue.tr.current_tick] run damage @s 12.25 blue:tr/tidal by b163102f-0-64-0-1 from @a[tag=blue.tr.current_tick,limit=1]
execute if entity @s[type=trident] on origin if entity @s[advancements={blue:tr/tags={tide_trophy=false}}] run tag @e[distance=..7,type=!#blue:shared/peaceful,tag=!blue.tr.current_tick] add blue.tr.tide_trophy
execute if entity @s[type=trident] on origin if entity @s[advancements={blue:tr/tags={tide_trophy=false}}] run schedule function blue:tr/effects/tide/aquatic/burst/remove_tag 4s
execute if entity @s[type=trident] run kill b163102f-0-64-0-1
playsound item.trident.return player @a[distance=..26] ~ ~ ~ 1.2 0.9
particle dust_color_transition{from_color:[0f,0.5f,0.8f],scale:1.1f,to_color:[0f,0f,1f]} ~ ~0.5 ~ 3 0.3 3 0 200 normal @a[scores={blue.particles=2..}]
particle dust_color_transition{from_color:[0f,0.5f,0.8f],scale:1.1f,to_color:[0f,0f,1f]} ~ ~0.5 ~ 3 0.3 3 0 300 normal @a[scores={blue.particles=1..}]
particle dust_color_transition{from_color:[0f,0.5f,0.8f],scale:1.1f,to_color:[0f,0f,1f]} ~ ~0.5 ~ 3 0.3 3 0 200 force
particle fishing ~ ~0.6 ~ 0 0 0 0.125 150
particle enchanted_hit ~ ~0.7 ~ 0.2 0.2 0.2 2 300 normal @a[scores={blue.particles=1..}]
scoreboard players set #.tide.cancel blue.misc 1
scoreboard players set @s[type=player] blue.tr.primary_cooldown 20
scoreboard players remove @s[type=player] blue.tr.third_data 1
execute if entity @s[type=trident] on origin run scoreboard players set @s blue.tr.primary_cooldown 20
execute if entity @s[type=trident] on origin run scoreboard players remove @s blue.tr.third_data 1
fill ~3 ~0.5 ~3 ~-3 ~-0.5 ~-3 air replace fire