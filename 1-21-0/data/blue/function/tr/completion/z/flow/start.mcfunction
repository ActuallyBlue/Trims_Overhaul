execute if score #.tr.repeat_objective_completion blue.config matches 1 if score #.tr.flow_completed blue.config matches 1.. run scoreboard players operation #.tr.flow_completed blue.config = #.tr.objective_completion blue.config
execute unless score #.tr.flow_completed blue.config matches 1.. run scoreboard players operation #.tr.flow_completed blue.config = #.tr.objective_completion blue.config
execute positioned ^ ^ ^3 run particle trial_spawner_detection_ominous ~ ~13.5 ~ 2.5 3 2.5 0 160
playsound block.trial_spawner.ominous_activate player @a[distance=..64] ~ ~ ~ 3 0.5
playsound entity.breeze.inhale player @a[distance=..40] ~ ~ ~ 2 0.5
scoreboard players operation #.link blue.id = @s blue.id
execute positioned ^ ^ ^3 run summon item_display ~ ~15.5 ~ {Tags:["blue.tr.completion.root","blue.tr.completion.entity","blue.tr.completion.flow"],interpolation_duration:8,item:{id:mace},item_display:"fixed",view_range:10,transformation:{left_rotation:[0f,0f,-0.92f,0.38f],right_rotation:[0,0,0,1],translation:[0,0,0],scale:[3,3,3]}}
execute as @e[tag=blue.tr.completion.flow,distance=..32,type=item_display] unless score @s blue.id matches 1.. run scoreboard players operation @s blue.id = #.link blue.id
execute as @e[tag=blue.tr.completion.flow,predicate=blue:shared/id_link,distance=..32,type=item_display,limit=1] positioned as @s run tp @s ~ ~ ~ ~ 0
data modify entity @e[tag=blue.tr.completion.flow,predicate=blue:shared/id_link,distance=..32,type=item_display,limit=1] teleport_duration set value 1
schedule function blue:tr/completion/z/loop 1t