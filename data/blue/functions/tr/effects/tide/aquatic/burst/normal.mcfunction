execute unless entity @s[type=trident] as @e[distance=..4.5,type=!#blue:shared/peaceful,tag=!blue.tr.current_tick] run damage @s 7 blue:tr/tidal by @a[tag=blue.tr.current_tick,limit=1]
execute unless entity @s[type=trident] run playsound item.trident.return player @a[distance=..40] ~ ~ ~ 1.1 1.6
execute if entity @s[type=trident] run summon marker ~ ~ ~ {UUID:[I;-1318907857,100,0,1]}
execute if entity @s[type=trident] as @e[distance=..4.5,type=!#blue:shared/peaceful,tag=!blue.tr.current_tick] run damage @s 7 blue:tr/tidal by b163102f-0-64-0-1 from @a[tag=blue.tr.current_tick,limit=1]
execute if entity @s[type=trident] run kill b163102f-0-64-0-1
particle enchanted_hit ~ ~0.7 ~ 0.2 0.2 0.2 1.5 200 normal @a[scores={blue.particles=1..}]
particle splash ~ ~0.8 ~ 2 0.3 2 1 200 normal @a[scores={blue.particles=1..}]
particle splash ~ ~0.6 ~ 2 0.3 2 1 200 force
particle splash ~ ~0.6 ~ 2 0.3 2 1 200
particle fishing ~ ~0.6 ~ 0 0 0 0.1 90
scoreboard players set @s[type=player] blue.tr.primary_cooldown 20
scoreboard players remove @s[type=player] blue.tr.third_data 1
execute if entity @s[type=trident] on origin run scoreboard players set @s blue.tr.primary_cooldown 20
execute if entity @s[type=trident] on origin run scoreboard players remove @s blue.tr.third_data 1
fill ~2.25 ~0.5 ~2.25 ~-2.25 ~-0.5 ~-2.25 air replace fire