execute if score #.tr.repeat_objective_completion blue.config matches 1 if score #.tr.spire_completed blue.config matches 1.. run scoreboard players operation #.tr.spire_completed blue.config = #.tr.objective_completion blue.config
execute unless score #.tr.spire_completed blue.config matches 1.. run scoreboard players operation #.tr.spire_completed blue.config = #.tr.objective_completion blue.config
playsound entity.ender_dragon.ambient player @a[distance=..40] ~ ~ ~ 2 0.8
playsound block.end_portal_frame.fill player @a[distance=..40] ~ ~ ~ 2 0.6
playsound entity.enderman.teleport player @a[distance=..40] ~ ~ ~ 2 0.5
particle reverse_portal ~ ~1.5 ~ 0 0 0 3 140 force
particle portal ~ ~1 ~ 1 1 1 10 200 force
particle witch ~ ~1.5 ~ 1 1 1 0.3 130
particle portal ~ ~1.5 ~ 0 0 0 3 220
scoreboard players operation #.link blue.id = @s blue.id
summon block_display ~ ~-0.4 ~ {Tags:["blue.tr.completion.root","blue.tr.completion.entity","blue.tr.completion.spire"],brightness:{block:15,sky:15},interpolation_duration:14,block_state:{Name:dragon_egg,id:dragon_egg},view_range:10,transformation:{left_rotation:[0,0,0,1],right_rotation:[0,0,0,1],translation:[-0.05f,1.85f,-0.05f],scale:[0.1f,0.1f,0.1f]}}
execute as @e[tag=blue.tr.completion.spire,distance=..24,type=block_display] unless score @s blue.id matches 1.. run scoreboard players operation @s blue.id = #.link blue.id
schedule function blue:tr/completion/z/loop 1t
effect give @s darkness 4 100
effect give @s slowness 3 100
effect give @s weakness 3 100
execute at @s run tp @s @s