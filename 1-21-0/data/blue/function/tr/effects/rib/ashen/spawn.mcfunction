execute if score #.rib.strict_spawn blue.config matches 1 if score @s blue.tr.combat matches -100.. run return fail
execute store result score #.temp blue.misc if entity @e[team=blue.tr.rib,type=!player,distance=..32,limit=8]
execute if score #.temp blue.misc matches 8.. run return fail
execute store result score #.temp blue.misc run random value 1..12
execute if score #.temp blue.misc matches 1..4 run summon wither_skeleton ~ ~ ~ {Team:"blue.tr.rib",Tags:["blue.tr.rib.mob"],active_effects:[{id:"resistance",duration:120,show_particles:false},{id:"fire_resistance",duration:120}],DeathLootTable:""}
execute if score #.temp blue.misc matches 5..8 run summon blaze ~ ~ ~ {Team:"blue.tr.rib",Tags:["blue.tr.rib.mob"],active_effects:[{id:"resistance",duration:120,show_particles:false},{id:"fire_resistance",duration:120}],DeathLootTable:""}
execute if score #.temp blue.misc matches 9..10 run summon magma_cube ~ ~ ~ {Size:1,Team:"blue.tr.rib",Tags:["blue.tr.rib.mob"],active_effects:[{id:"resistance",duration:120,show_particles:false},{id:"fire_resistance",duration:120}],DeathLootTable:""}
execute if score #.temp blue.misc matches 11 run summon hoglin ~ ~ ~ {Team:"blue.tr.rib",Tags:["blue.tr.rib.mob"],active_effects:[{id:"resistance",duration:120,show_particles:false},{id:"fire_resistance",duration:120}],DeathLootTable:""}
execute if score #.temp blue.misc matches 12 run summon piglin_brute ~ ~ ~ {Team:"blue.tr.rib",Tags:["blue.tr.rib.mob"],equipment:{mainhand:{id:golden_axe}},HandItems:[{id:golden_axe},{}],active_effects:[{id:"resistance",duration:120,show_particles:false},{id:"fire_resistance",duration:120}],DeathLootTable:""}
scoreboard players operation @e[tag=blue.tr.rib.mob,distance=..0.1,limit=1] blue.id = @s blue.id
execute store result storage blue:trims temp.id int 1 run scoreboard players get @s blue.id
execute as @a[distance=..22] run function blue:tr/delayed/cmd/trust/define/player
damage @e[tag=blue.tr.rib.mob,distance=..0.1,limit=1] 0 player_attack by @p[tag=!blue.tr.trusted_player,distance=..20]
tag @a[tag=blue.tr.trusted_player] remove blue.tr.trusted_player
execute unless score @s blue.tr.secondary_data matches 1000.. run scoreboard players add @s blue.tr.secondary_data 100
particle smoke ~ ~1 ~ 0.3 0.4 0.3 0 32
execute unless score #.tr.no_trim_teams blue.config matches 1 run team join blue.tr.rib