scoreboard players set #.temp blue.misc 0
function blue:tr/effects/ward/stonewall
scoreboard players reset @s blue.tr.primary_data
scoreboard players operation #.temp blue.misc = @s blue.tr.damage_blocked
execute unless score #.temp blue.misc matches 400.. run return 0
effect clear @s slowness
scoreboard players set @s blue.tr.primary_cooldown 180
scoreboard players operation #.link blue.id = @s blue.id
execute if entity @s[x_rotation=75..90] run function blue:tr/effects/ward/kinetic/field/create
execute if entity @s[x_rotation=75..90] run return 0
execute positioned ^ ^ ^1 summon block_display run function blue:tr/effects/ward/kinetic/primary_entity
summon block_display ^ ^ ^1 {Tags:["smithed.entity","smithed.strict","blue.tr.ward.barrier"],block_state:{Name:"tinted_glass"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[2f,2f,0.2f],translation:[-1f,-1f,0.25f]}}
summon block_display ^ ^ ^1 {Tags:["smithed.entity","smithed.strict","blue.tr.ward.barrier"],block_state:{Name:"tinted_glass"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1f,1f,0.2f],translation:[-0.5f,-0.5f,0.4f]}}
tp @e[tag=blue.tr.ward.barrier,predicate=!blue:shared/has_vehicle,distance=..5,type=block_display,limit=2] ^ ^ ^1 ~ ~
execute as @e[tag=blue.tr.ward.barrier,predicate=!blue:shared/has_vehicle,distance=..5,type=block_display] run ride @s mount @e[tag=blue.tr.ward.barrier_primary,predicate=blue:shared/id_link,distance=..5,type=block_display,limit=1]
playsound entity.minecart.riding player @a[distance=..16] ~ ~ ~ 2 2
playsound entity.player.attack.crit player @a ~ ~ ~ 0.75 0.5