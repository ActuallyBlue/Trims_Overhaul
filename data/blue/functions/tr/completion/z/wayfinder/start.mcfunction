execute if score #.tr.repeat_objective_completion blue.config matches 1 if score #.tr.wayfinder_completed blue.config matches 1.. run scoreboard players operation #.tr.wayfinder_completed blue.config = #.tr.objective_completion blue.config
execute unless score #.tr.wayfinder_completed blue.config matches 1.. run scoreboard players operation #.tr.wayfinder_completed blue.config = #.tr.objective_completion blue.config
playsound block.respawn_anchor.ambient player @a[distance=..40] ~ ~ ~ 2 2
playsound block.respawn_anchor.ambient player @a[distance=..40] ~ ~ ~ 2 2
playsound item.lodestone_compass.lock player @a[distance=..40] ~ ~ ~ 2 1
playsound block.end_portal.spawn player @a[distance=..32] ~ ~ ~ 1.5 1.6
scoreboard players set #.temp blue.misc 440
data modify storage blue:trims item.Item.id set value "minecraft:compass"
execute positioned ~ ~42 ~ run function blue:tr/effects/wayfinder/warp/raycast
scoreboard players operation #.link blue.id = @s blue.id
execute anchored eyes run summon item_display ^ ^ ^4 {Tags:["blue.tr.completion.root","blue.tr.completion.entity","blue.tr.completion.wayfinder"],brightness:{block:15,sky:15},interpolation_duration:6,teleport_duration:10,item:{id:filled_map,Count:1b},item_display:"fixed",billboard:"center",transformation:{left_rotation:[0,0,0,1],right_rotation:[0,0,0,1],translation:[0,0,0],scale:[0,0,0]},view_range:10}
execute anchored eyes run summon item_display ^-1.3 ^0.9 ^3 {Tags:["blue.tr.completion.entity","blue.tr.completion.wayfinder","blue.tr.completion.wayfinder.compass"],brightness:{block:15,sky:15},interpolation_duration:6,teleport_duration:10,item:{id:compass,Count:1b},item_display:"fixed",billboard:"center",transformation:{left_rotation:[0,0,0,1],right_rotation:[0,0,0,1],translation:[0,0,0],scale:[0,0,0]},view_range:10}
execute anchored eyes run summon item_display ^1.3 ^0.9 ^3 {Tags:["blue.tr.completion.entity","blue.tr.completion.wayfinder","blue.tr.completion.wayfinder.fishing_rod"],brightness:{block:15,sky:15},interpolation_duration:6,teleport_duration:10,item:{id:fishing_rod,Count:1b},item_display:"fixed",billboard:"center",transformation:{left_rotation:[0,0,0,1],right_rotation:[0,0,0,1],translation:[0,0,0],scale:[0,0,0]},view_range:10}
execute anchored eyes run summon item_display ^ ^-1.4 ^3 {Tags:["blue.tr.completion.entity","blue.tr.completion.wayfinder","blue.tr.completion.wayfinder.clock"],brightness:{block:15,sky:15},interpolation_duration:6,teleport_duration:10,item:{id:clock,Count:1b},item_display:"fixed",billboard:"center",transformation:{left_rotation:[0,0,0,1],right_rotation:[0,0,0,1],translation:[0,0,0],scale:[0,0,0]},view_range:10}
execute as @e[tag=blue.tr.completion.wayfinder,distance=..24,type=item_display] unless score @s blue.id matches 1.. run scoreboard players operation @s blue.id = #.link blue.id
schedule function blue:tr/completion/z/loop 1t