scoreboard players add @s blue.tr.primary_data 1
execute if score @s blue.tr.primary_data matches -2 run scoreboard players set @s blue.tr.primary_cooldown 1
execute if score @s blue.tr.fourth_data matches -40.. run scoreboard players remove @s blue.tr.fourth_data 1
execute if score @s blue.tr.fourth_data matches 1.. run particle end_rod ~ ~0.7 ~ 0.1 0.3 0.1 0.02 2
execute if score @s blue.tr.fourth_data matches ..0 run particle enchanted_hit ~ ~ ~ 0.2 0.3 0.2 0.7 10
execute if score @s blue.tr.fourth_data matches ..0 run scoreboard players reset #.cast blue.misc
execute if score @s blue.tr.fourth_data matches ..0 unless score #.spire.limit_plunge blue.config matches 0 rotated ~ 20 positioned ^ ^ ^2 run function blue:tr/effects/spire/plunge/cast
execute if score @s blue.tr.fourth_data matches ..-40 run scoreboard players reset @s blue.tr.fourth_data
execute if score @s blue.tr.primary_data matches -600..-549 as @a[distance=0.01..48,tag=!blue.tr.current_tick] at @s positioned ~-0.5 ~-0.5 ~-0.5 if entity @e[tag=blue.tr.plunge_aec,dy=2,limit=1,type=area_effect_cloud] run effect give @s instant_damage 3 0 true
execute if score @s blue.tr.primary_data matches -600..-549 as @e[type=!#blue:shared/peaceful,type=!player,distance=0.01..48] at @s positioned ~-0.5 ~-1 ~-0.5 if entity @e[tag=blue.tr.plunge_aec,dy=2,limit=1,type=area_effect_cloud] run damage @s 5 magic
execute unless score @s blue.tr.primary_data matches ..-600 run return fail
execute if predicate {"condition":"any_of","terms":[{"condition":"entity_properties","entity":"this","predicate":{"flags":{"is_flying":true},"equipment":{"chest":{"items":"elytra"}}}},{"condition":"location_check","predicate":{"block":{"blocks":["water","lava"]}}}]} run function blue:tr/effects/spire/plunge/end
effect give @s slow_falling 1 10 true
particle dragon_breath ~ ~0.7 ~ 0.3 0.3 0.3 0.02 3 force
execute if score @s blue.tr.third_data matches 40.. run particle dragon_breath ~ ~0.7 ~ 0.35 0.35 0.35 0.02 4 normal @a[scores={blue.particles=1..}]
execute if score @s blue.tr.third_data matches 50.. run particle dragon_breath ~ ~0.7 ~ 0.4 0.4 0.4 0.02 6 normal @a[scores={blue.particles=1..}]
execute if score @s blue.tr.third_data matches 50.. run particle dragon_breath ~ ~0.7 ~ 0.4 0.4 0.4 0.02 4 normal @a[scores={blue.particles=2..}]
execute if score @s blue.tr.third_data matches 70.. run particle dragon_breath ~ ~0.7 ~ 0.45 0.45 0.45 0.02 6
execute if score @s blue.tr.third_data matches 70.. run particle dragon_breath ~ ~0.7 ~ 0.45 0.45 0.45 0.02 4 force
particle end_rod ~ ~0.7 ~ 0.4 0.4 0.4 0.02 1
execute if block ~ ~-1 ~ #blue:shared/passable if block ~0.5 ~-1 ~ #blue:shared/passable if block ~ ~-1 ~0.5 #blue:shared/passable if block ~-0.5 ~-1 ~ #blue:shared/passable if block ~ ~-1 ~-0.5 #blue:shared/passable if block ~0.5 ~-1 ~0.5 #blue:shared/passable if block ~0.5 ~-1 ~0.5 #blue:shared/passable if block ~-0.5 ~-1 ~0.5 #blue:shared/passable if block ~0.5 ~-1 ~-0.5 #blue:shared/passable if block ~0.5 ~-1 ~-0.5 #blue:shared/passable if block ~-0.5 ~-1 ~0.5 #blue:shared/passable if block ~-0.5 ~-1 ~-0.5 #blue:shared/passable if block ~-0.5 ~-1 ~-0.5 #blue:shared/passable run return fail
execute unless predicate {"condition":"location_check","predicate":{"block":{}}} run return fail
scoreboard players set @s blue.tr.secondary_cooldown 1
scoreboard players set @s blue.tr.primary_data -600
execute if score @s blue.tr.third_data matches ..54 run return fail
execute as @e[type=!#blue:shared/peaceful,distance=0.01..24] run damage @s 13 indirect_magic by @a[tag=blue.tr.current_tick,limit=1]
summon area_effect_cloud ~ ~ ~ {Rotation:[0,180],Tags:["blue.tr.plunge_aec"],custom_particle:{type:"witch"},Particle:{type:"witch"},Duration:31,Radius:3,RadiusPerTick:0.5,WaitTime:0s}
playsound entity.ender_dragon.shoot player @a[x=0] ~ ~ ~ 3 0.5
playsound entity.dragon_fireball.explode player @a[x=0] ~ ~ ~ 3 1
particle dragon_breath ~ ~0.25 ~ 0 0 0 0.4 512