execute unless items entity @s armor.feet *[enchantments~[{enchantments:depth_strider}]] run effect give @s dolphins_grace 1 0 true
execute unless score #.swimming blue.misc matches 1 if score @s blue.tr.ambient matches 0 run particle bubble ~ ~0.7 ~ 0.22 0.35 0.22 0 1 normal @a[scores={blue.particles=1..},distance=..64]
execute if score #.swimming blue.misc matches 1 if score @s blue.tr.ambient matches 0 run particle bubble ~ ~0.3 ~ 0.15 0.15 0.15 0 1 normal @a[scores={blue.particles=1..},distance=..64]
execute if score #.20 blue.misc matches 10 run effect give @s water_breathing 2 0 true
scoreboard players remove #.tide.recharge blue.misc 15