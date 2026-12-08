execute unless score @s blue.tr.fourth_data matches 1.. run scoreboard players set @s blue.tr.fourth_data 60
scoreboard players set #.temp blue.misc 0
execute if entity @s[tag=blue.tr.ward.stonewall] run function blue:tr/effects/ward/stonewall
scoreboard players reset @s blue.tr.primary_data
scoreboard players reset @s blue.tr.third_data
scoreboard players operation #.temp blue.misc = @s blue.tr.damage_blocked
execute unless score #.temp blue.misc matches 400.. run return 0
effect clear @s slowness
scoreboard players set @s blue.tr.primary_cooldown 180
scoreboard players operation #.link blue.id = @s blue.id
execute if entity @s[x_rotation=75..90] run function blue:tr/effects/ward/kinetic/field/create
execute if entity @s[x_rotation=75..90] run return 0
scoreboard players set #.tr.entity_exists blue.misc 1
execute positioned ^ ^ ^1 summon item_display run function blue:tr/effects/ward/kinetic/barrier/primary_entity
summon item_display ^ ^ ^2 {Tags:["smithed.entity","smithed.strict","blue.tr.ward.barrier"],item:{id:"tinted_glass",Count:1b},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[2f,2f,0.2f],translation:[0.0,0.0,0.25]}}
summon item_display ^ ^ ^2 {Tags:["smithed.entity","smithed.strict","blue.tr.ward.barrier"],item:{id:"tinted_glass",Count:1b},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1f,1f,0.2f],translation:[0.0,0.0,0.45]}}
tp @e[tag=blue.tr.ward.barrier,predicate=!blue:shared/has_vehicle,distance=..5,type=item_display,limit=2] ^ ^ ^1 ~ ~
execute as @e[tag=blue.tr.ward.barrier,predicate=!blue:shared/has_vehicle,distance=..5,type=item_display,sort=nearest,limit=2] run ride @s mount @e[tag=blue.tr.ward.barrier_primary,predicate=blue:shared/id_link,distance=..5,type=item_display,sort=nearest,limit=1]
playsound entity.minecart.riding player @a[distance=..20] ^ ^ ^3 2 2
playsound item.shield.block player @a[distance=..16] ^ ^ ^1 1 0.7
execute positioned ^ ^ ^1 positioned ~-1.5 ~-2 ~-1.5 as @e[type=#blue:tr/barrier_deflectable,tag=!blue.tr.ward.deflected,tag=!smithed.strict,dx=2,dy=3,dz=2] positioned as @s run function blue:tr/effects/ward/kinetic/barrier/shootfacing
execute positioned ^ ^ ^1 positioned ~-1.5 ~-2 ~-1.5 as @e[type=!#blue:shared/no_ai,tag=!smithed.strict,type=!player,dx=2,dy=3,dz=2] positioned as @s run function blue:tr/effects/ward/kinetic/barrier/shootfacing
execute positioned ^ ^ ^1 positioned ~-1.5 ~-2 ~-1.5 as @a[predicate=!blue:shared/id_link,gamemode=!spectator,gamemode=!creative,dx=2,dy=3,dz=2] positioned as @s run function blue:tr/effects/ward/kinetic/barrier/hit