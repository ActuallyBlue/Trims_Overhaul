tp @s ^ ^ ^1 ~ ~
data merge entity @s {teleport_duration:1,Tags:["smithed.entity","smithed.strict","blue.tr.entity","blue.tr.ward.barrier_primary"],block_state:{Name:"tinted_glass"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[3f,3f,0.3f],translation:[-1.5f,-1.5f,0f]}}
scoreboard players operation @s blue.tr.damage_blocked = #.temp blue.misc
scoreboard players operation @s blue.id = #.link blue.id