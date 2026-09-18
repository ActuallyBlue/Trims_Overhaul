scoreboard players add @s blue.tr.ambient 1
execute if score @s blue.tr.ambient matches 4.. store success score @s blue.tr.ambient run particle smoke ~ ~0.5 ~ 0.2 0.3 0.2 0.015 1 normal @a[scores={blue.particles=1..},distance=..64]
execute if entity @e[distance=..8,limit=1,nbt={fuse:1s},type=tnt] run function blue:tr/effects/shaper/invul
execute positioned ^ ^0.5 ^1.5 as @e[distance=..6,tag=!blue.tr.checked,type=item] run function blue:tr/effects/shaper/item
execute if score @s blue.tr.ambient matches 2 run particle smoke ~ ~0.5 ~ 0.2 0.3 0.2 0.015 2 normal @a[scores={blue.particles=2..},distance=..64]
execute store result score #.temp blue.misc run data get entity @s FallDistance
execute if entity @s[tag=blue.tr.shaper.absorption,nbt={OnGround:1b}] run function blue:tr/effects/shaper/absorption
execute if entity @s[tag=blue.tr.shaper.falling] run function blue:tr/effects/shaper/fall
tag @s[tag=blue.tr.shaper.falling] remove blue.tr.shaper.falling
execute if score #.difficulty blue.misc matches 3.. if score #.temp blue.misc matches 48.. run tag @s add blue.tr.shaper.falling
execute if score #.difficulty blue.misc matches 2 if score #.temp blue.misc matches 32.. run tag @s add blue.tr.shaper.falling
execute if score #.difficulty blue.misc matches ..1 if score #.temp blue.misc matches 26.. run tag @s add blue.tr.shaper.falling