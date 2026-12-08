execute if score #.temp blue.misc matches ..46 run particle portal ~ ~1 ~ 0.1 0.4 0.1 2 28 force
particle dragon_breath ~ ~1 ~ 0.6 0.9 0.6 0.03 5
particle reverse_portal ~ ~1 ~ 0.5 0.8 0.5 0.1 6
particle witch ~ ~1 ~ 0.9 1.3 0.9 0.1 12 force
execute if score #.temp blue.misc matches 18..19 run data modify entity @s interpolation_duration set value 2
scoreboard players add @s blue.tr.combat 1
scoreboard players set @s[scores={blue.tr.combat=5}] blue.tr.combat 1
data merge entity @s[scores={blue.tr.combat=1}] {start_interpolation:0,transformation:{left_rotation:[0f,0f,0.06f,1f],translation:[-1.39f,0.12f,-1.6f]}}
data merge entity @s[scores={blue.tr.combat=2}] {start_interpolation:0,transformation:{left_rotation:[-0.06f,0f,0f,1f],translation:[-1.6f,0.12f,-1.39f]}}
data merge entity @s[scores={blue.tr.combat=3}] {start_interpolation:0,transformation:{left_rotation:[0f,0f,-0.06f,1f],translation:[-1.78f,0.51f,-1.6f]}}
data merge entity @s[scores={blue.tr.combat=4}] {start_interpolation:0,transformation:{left_rotation:[0.06f,0f,0f,1f],translation:[-1.6f,0.51f,-1.78f]}}