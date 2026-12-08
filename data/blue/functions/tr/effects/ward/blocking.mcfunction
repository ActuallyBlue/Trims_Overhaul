advancement revoke @s only blue:tr/tags using_shield
execute if entity @s[tag=blue.tr.ward.stonewall,predicate=!blue:shared/is_sneaking] run function blue:tr/effects/ward/stonewall
execute if entity @s[tag=!blue.tr.ward.stonewall,predicate=blue:shared/is_sneaking] run function blue:tr/effects/ward/stonewall
execute unless score @s blue.tr.primary_data matches 10.. run function blue:tr/effects/ward/parrying
execute if score #.ward.auto_damage blue.config matches -1 run title @s[scores={blue.tr.primary_data=10..}] actionbar [{"translate":"blue.tr.kinetic_deflection_name","fallback":"Kinetic Deflection","color":"#7D91D5"},{"translate":"blue.tr.is_disabled","fallback":" is disabled on this server","color":"gray"}]
execute if score #.ward.auto_damage blue.config matches -1 run return 0
execute if entity @s[scores={blue.tr.primary_cooldown=1..,blue.tr.primary_data=10..}] run function blue:tr/effects/display_primary_cooldown
execute if score @s blue.tr.primary_cooldown matches 1.. run scoreboard players reset @s blue.tr.damage_blocked
execute if score @s blue.tr.primary_cooldown matches 1.. run return 0
scoreboard players operation @s blue.tr.damage_blocked += #.ward.auto_damage blue.config
execute if biome ~ ~ ~ deep_dark run scoreboard players add @s blue.tr.damage_blocked 3
execute if score @s blue.tr.damage_blocked matches 2002.. run scoreboard players set @s blue.tr.damage_blocked 2001
scoreboard players operation #.temp blue.misc = @s blue.tr.damage_blocked
execute store success score #.cast blue.misc run scoreboard players remove #.temp blue.misc 400
execute unless entity @s[x_rotation=75..90] run function blue:tr/effects/ward/kinetic/barrier/preview
execute if entity @s[x_rotation=75..90] if score #.temp blue.misc matches 1.. anchored feet rotated ~ 0 positioned ^2.25 ^ ^-0.1 run function blue:tr/effects/ward/kinetic/field/preview
execute if score @s blue.tr.damage_blocked matches 400..800 run effect give @s slowness 1 0 true
execute if score @s blue.tr.damage_blocked matches 801..1200 run effect give @s slowness 1 1 true
execute if score @s blue.tr.damage_blocked matches 1201..1600 run effect give @s slowness 1 2 true
execute if score @s blue.tr.damage_blocked matches 1601..2000 run effect give @s slowness 1 3 true
execute if score @s blue.tr.damage_blocked matches 2001.. run effect give @s slowness 1 4 true
execute store result storage blue:trims temp.int int 0.0025 run scoreboard players get @s blue.tr.damage_blocked
execute store result score #.temp blue.misc run data get storage blue:trims temp.int
execute if score #.temp blue.misc = @s blue.tr.third_data run return 0
scoreboard players operation @s blue.tr.third_data = #.temp blue.misc
execute if score @s blue.tr.damage_blocked matches 400..800 run playsound item.shield.block player @a[distance=..20] ~ ~ ~ 0.7 1.3
execute if score @s blue.tr.damage_blocked matches 801..1200 run playsound item.shield.block player @a[distance=..20] ~ ~ ~ 0.75 1.1
execute if score @s blue.tr.damage_blocked matches 1201..1600 run playsound item.shield.block player @a[distance=..20] ~ ~ ~ 0.8 0.9
execute if score @s blue.tr.damage_blocked matches 1601..2000 run playsound item.shield.block player @a[distance=..20] ~ ~ ~ 0.85 0.7
execute if score @s blue.tr.damage_blocked matches 2001.. run playsound item.shield.block player @a[distance=..20] ~ ~ ~ 0.9 0.5