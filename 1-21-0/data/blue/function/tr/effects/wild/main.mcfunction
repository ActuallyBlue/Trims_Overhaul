scoreboard players remove @s[scores={blue.tr.secondary_cooldown=1..}] blue.tr.secondary_cooldown 1
scoreboard players operation #.link blue.id = @s blue.id
execute if score #.20 blue.misc matches 7 if entity @s[tag=!blue.tr.wild.placing] run particle spore_blossom_air ~ ~0.9 ~ 0.1 0.3 0.1 0 1 normal @a[scores={blue.particles=1..},distance=..64]
execute if score #.20 blue.misc matches 15 run function blue:tr/effects/wild/zoologist
execute unless score @s blue.tr.secondary_cooldown matches 1.. if predicate blue:tr/florist anchored eyes run function blue:tr/effects/wild/florist/main
execute if entity @s[tag=blue.tr.wild.florist,predicate=!blue:tr/florist] run function blue:tr/effects/wild/florist/reset
damage @e[type=!#blue:shared/peaceful,distance=..0.6,tag=!blue.tr.current_tick,limit=1] 4.5 blue:tr/poke by @s
execute store success score @s blue.tr.ambient unless score @s blue.tr.ambient matches 1
execute if score @s blue.tr.ambient matches 0 unless block ~ ~-0.5 ~ #blue:shared/passable run particle falling_spore_blossom ~ ~0.25 ~ 0.22 0.1 0.22 1 1 normal @a[scores={blue.particles=1..},distance=..64]
execute if score @s blue.tr.ambient matches 1 unless block ~ ~-0.5 ~ #blue:shared/passable run particle falling_spore_blossom ~ ~0.25 ~ 0.22 0.1 0.22 1 1 normal @a[scores={blue.particles=2..},distance=..64]
execute if score #.60 blue.misc matches 40 store result score @s blue.tr.secondary_data if entity @e[tag=blue.tr.wild.trap,predicate=blue:shared/id_link,type=marker]
execute if score #.60 blue.misc matches 40 if score @s blue.tr.secondary_data > #.wild.trap_limit blue.config run kill @e[tag=blue.tr.wild.trap,predicate=blue:shared/id_link,sort=furthest,limit=1,type=marker]
execute if score @s blue.tr.secondary_data matches 1.. run function blue:tr/delayed/cmd/trust/define/main
execute if score @s blue.tr.secondary_data matches 1.. as @e[tag=blue.tr.wild.trap,predicate=blue:shared/id_link,type=marker] at @s positioned ~ ~1.25 ~ run function blue:tr/effects/wild/trap/entity
execute if score @s blue.tr.secondary_data matches 1.. positioned ^ ^ ^1 facing entity @e[tag=blue.tr.wild.trap,predicate=blue:shared/id_link,distance=..32,type=marker] eyes positioned ^ ^ ^-1 at @s[distance=..0.1] anchored eyes run function blue:tr/effects/wild/trap/looking
tag @a[tag=blue.tr.trusted_player] remove blue.tr.trusted_player
execute if entity @s[tag=blue.tr.wild.looking] unless score #.temp blue.misc matches -1 run function blue:tr/effects/wild/trap/reset_looking
execute if block ~ ~-1 ~ #blue:trims/trap_placeable if predicate blue:shared/is_sneaking unless predicate blue:shared/moving align xyz positioned ~0.5 ~ ~0.5 unless score @s blue.tr.primary_cooldown matches 1.. run function blue:tr/effects/wild/trap/placing
execute if score @s blue.tr.primary_data matches 1.. if entity @s[tag=!blue.tr.wild.placing] run function blue:tr/effects/wild/trap/reset
tag @s[tag=blue.tr.wild.placing] remove blue.tr.wild.placing