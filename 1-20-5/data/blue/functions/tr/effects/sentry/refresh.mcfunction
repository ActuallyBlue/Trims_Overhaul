data modify storage blue:trims temp.effects set from entity @s active_effects[{id:"minecraft:hero_of_the_village"}]
effect clear @s hero_of_the_village
execute store result score #.temp blue.misc run data get storage blue:trims temp.effects.duration
execute store result score #.temp0 blue.misc run data get storage blue:trims temp.effects.amplifier
data remove storage blue:trims temp.effects
execute if score @s blue.tr.primary_cooldown matches 140 run scoreboard players remove #.temp blue.misc 18000
execute if score #.temp blue.misc matches ..30 run scoreboard players remove #.temp0 blue.misc 1
execute if score #.temp0 blue.misc matches ..-1 run return fail
execute if score #.temp blue.misc matches ..30 run scoreboard players add #.temp blue.misc 24000
execute store result storage blue:trims merge.aec.potion_contents.custom_effects[0].duration int 1 run scoreboard players get #.temp blue.misc
execute store result storage blue:trims merge.aec.potion_contents.custom_effects[0].amplifier int 1 run scoreboard players get #.temp0 blue.misc
data modify storage blue:trims merge.aec.Particle set value {type:"block",block_state:"air"}
data modify storage blue:trims merge.aec.Owner set from entity @s UUID
scoreboard players operation #.link blue.id = @s blue.id
execute positioned ~ ~1 ~ summon area_effect_cloud run data modify entity @s {} merge from storage blue:trims merge.aec
execute positioned ~ ~1 ~ as @e[tag=blue.tr.sentry.refresh_cloud,type=area_effect_cloud,distance=..3] unless score @s blue.id matches 1.. run scoreboard players operation @s blue.id = #.link blue.id
schedule function blue:tr/effects/sentry/aec_loop 1t