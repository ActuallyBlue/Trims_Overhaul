tp @s ~ ~ ~ ~ ~
data merge entity @s {teleport_duration:1,Tags:["smithed.entity","smithed.strict","blue.tr.entity","blue.tr.ward.barrier_primary"],item:{id:"tinted_glass",Count:1b},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[3f,3f,0.3f],translation:[0,0,0]}}
scoreboard players operation @s blue.tr.damage_blocked = #.temp blue.misc
scoreboard players operation @s blue.id = #.link blue.id