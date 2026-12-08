execute positioned ~ ~6 ~ as @e[distance=..32,tag=!blue.tr.checked,type=item] run function blue:tr/effects/shaper/item
execute unless score @s blue.tr.fourth_data matches 1 store success score @s blue.tr.fourth_data run scoreboard players set @s blue.tr.trophy_data 0
particle mycelium ~ ~-1 ~ 0.2 1 0.2 0 6 force
particle smoke ~ ~-1 ~ 0.4 1 0.4 0.06 16 force
particle lava ~ ~-1 ~ 0.3 1 0.3 0 3 force
particle smoke ~ ~-1 ~ 0.25 1 0.25 0.04 12
effect give @s resistance 2 3 true
effect give @s absorption 2 0 true
playsound entity.lightning_bolt.thunder player @s ~ ~-24 ~ 2 0.5
execute positioned ~-12 ~2 ~-12 run playsound entity.lightning_bolt.thunder player @a[dx=23,dy=-200,dz=23] ~ -128 ~ 0 0.5 0.5
execute unless score #.temp blue.misc matches ..1 unless score @s blue.tr.died matches 1.. run return 0
scoreboard players reset @s blue.tr.fourth_data
tag @s remove blue.tr.shaper.falling
particle explosion ~ ~0.5 ~ 0 1 0 0 4
stopsound @a[distance=..80] player entity.lightning_bolt.thunder
scoreboard players set #.temp blue.misc 0
execute if block ~ ~-1 ~ #fall_damage_resetting store success score #.temp blue.misc run playsound entity.generic.extinguish_fire player @a[distance=..40] ~ ~ ~ 1.5 1.75
execute if block ~ ~ ~ #fall_damage_resetting store success score #.temp blue.misc run playsound entity.generic.extinguish_fire player @a[distance=..40] ~ ~ ~ 1.5 1.75
execute if block ~ ~-1 ~ water store success score #.temp blue.misc run playsound entity.generic.extinguish_fire player @a[distance=..50] ~ ~ ~ 2.5 0.8
execute if block ~ ~ ~ water store success score #.temp blue.misc run playsound entity.generic.extinguish_fire player @a[distance=..50] ~ ~ ~ 2.5 0.8
execute if score #.temp blue.misc matches 1 run return 0
particle explosion_emitter ~ ~1 ~ 2 1 2 0 4
effect give @s resistance 1 4 true
effect give @s absorption 7 4 true
tag @s add blue.tr.shaper.absorption
summon tnt ~-0.6 ~ ~-0.6 {Fuse:0s,fuse:0s}
summon tnt ~0.6 ~ ~-0.6 {Fuse:0s,fuse:0s}
summon tnt ~-0.6 ~ ~0.6 {Fuse:0s,fuse:0s}
summon tnt ~0.6 ~ ~0.6 {Fuse:0s,fuse:0s}
summon tnt ~ ~-3 ~ {Fuse:0s,fuse:0s}
execute if score @s blue.tr.trophy_data matches 12.. run summon tnt ~ ~-5 ~ {Fuse:0s,fuse:0s}
execute if score @s blue.tr.trophy_data matches 12.. run summon tnt ~ ~-7 ~ {Fuse:0s,fuse:0s}
execute if entity @s[advancements={blue:tr/tags={shaper_trophy=false}},scores={blue.tr.trophy_data=12..}] run function blue:tr/effects/give_trophy