execute if score @s blue.tr.secondary_cooldown matches 1.. run function blue:tr/effects/secondary_cooldown
scoreboard players operation @s blue.tr.damage_blocked *= #3 blue.misc
execute store success score @s blue.tr.ambient unless score @s blue.tr.ambient matches 1
execute if score @s blue.tr.ambient matches 0 run particle dust_color_transition{from_color:[0f,0.2f,0.5f],scale:0.65f,to_color:[0f,0f,0f]} ~ ~0.7 ~ 0.25 0.3 0.25 0 1 normal @a[scores={blue.particles=1..},distance=..64]
execute if score @s blue.tr.ambient matches 1 run particle dust_color_transition{from_color:[0f,0.2f,0.5f],scale:0.65f,to_color:[0f,0f,0f]} ~ ~0.7 ~ 0.25 0.3 0.25 0 1 normal @a[scores={blue.particles=2..},distance=..64]
scoreboard players remove @s[scores={blue.tr.fourth_data=1..},advancements={blue:tr/tags={using_shield=false}}] blue.tr.fourth_data 1
execute if score @s blue.tr.primary_data matches 1.. if entity @s[advancements={blue:tr/tags={using_shield=false}}] anchored eyes run function blue:tr/effects/ward/kinetic/release
execute if entity @s[advancements={blue:tr/tags={using_shield=true}}] anchored eyes run function blue:tr/effects/ward/blocking
scoreboard players remove @s blue.tr.secondary_data 12
execute if score @s blue.tr.secondary_data >= @s blue.health run function blue:tr/effects/ward/resort/activate
scoreboard players operation @s blue.tr.secondary_data = @s blue.health
scoreboard players operation @s blue.tr.damage_blocked /= #3 blue.misc
execute unless score #.20 blue.misc matches 9 run return fail
execute if biome ~ ~ ~ deep_dark run return run attribute @s generic.armor_toughness modifier add b163102f-0-5-0-1 "blue:tr.trim" 0.15 add_multiplied_total
attribute @s generic.armor_toughness modifier remove b163102f-0-5-0-1