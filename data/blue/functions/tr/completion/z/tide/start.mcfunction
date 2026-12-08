execute if score #.tr.repeat_objective_completion blue.config matches 1 if score #.tr.tide_completed blue.config matches 1.. run scoreboard players operation #.tr.tide_completed blue.config = #.tr.objective_completion blue.config
execute unless score #.tr.tide_completed blue.config matches 1.. run scoreboard players operation #.tr.tide_completed blue.config = #.tr.objective_completion blue.config
playsound entity.elder_guardian.death player @a[distance=..64] ~ ~ ~ 3 0.5
playsound entity.elder_guardian.curse player @a[distance=..64] ~ ~ ~ 2 0.7
playsound block.conduit.activate player @a[distance=..40] ~ ~ ~ 2 0.5
playsound block.conduit.ambient player @a[distance=..40] ~ ~ ~ 2 0.5
particle bubble ~ ~0.4 ~ 0.3 0.3 0.3 2 220
particle fishing ~ ~0.4 ~ 0 0 0 0.1 130
particle nautilus ~ ~1.5 ~ 1 1 1 3 200 force
scoreboard players operation #.link blue.id = @s blue.id
summon item_display ~ ~ ~ {Tags:["blue.tr.completion.root","blue.tr.completion.entity","blue.tr.completion.tide"],interpolation_duration:15,teleport_duration:1,item:{id:tide_armor_trim_smithing_template,Count:1b},view_range:10,transformation:{left_rotation:[0,0,0,1],right_rotation:[0,0,0,1],translation:[0,0,0],scale:[0,0,0]}}
execute as @e[tag=blue.tr.completion.tide,distance=..24,type=item_display] unless score @s blue.id matches 1.. run scoreboard players operation @s blue.id = #.link blue.id
schedule function blue:tr/completion/z/loop 1t