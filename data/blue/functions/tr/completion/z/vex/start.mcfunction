execute if score #.tr.repeat_objective_completion blue.config matches 1 if score #.tr.vex_completed blue.config matches 1.. run scoreboard players operation #.tr.vex_completed blue.config = #.tr.objective_completion blue.config
execute unless score #.tr.vex_completed blue.config matches 1.. run scoreboard players operation #.tr.vex_completed blue.config = #.tr.objective_completion blue.config
playsound entity.vex.charge player @a[distance=..40] ~ ~ ~ 2 0.5
playsound entity.vex.death player @a[distance=..40] ~ ~ ~ 2 0.5
playsound entity.vex.death player @a[distance=..40] ~ ~ ~ 2 1
particle enchanted_hit ~ ~1 ~ 0.4 0.4 0.4 0.5 90 force
particle dust 0.81 0.78 0.65 1 ~ ~1 ~ 0.1 0.1 0.1 0.3 240 force
particle crit ~ ~1 ~ 0.3 0.3 0.3 0.5 110
particle soul ~ ~1 ~ 0.3 0.3 0.3 0.3 40
scoreboard players operation #.link blue.id = @s blue.id
summon item_display ~ ~1.2 ~ {Tags:["blue.tr.completion.root","blue.tr.completion.entity","blue.tr.completion.vex"],view_range:10,interpolation_duration:16,teleport_duration:3,item:{id:vex_armor_trim_smithing_template,Count:1b},view_range:10,transformation:{left_rotation:[0,0,0,1],right_rotation:[0,0,0,1],translation:[0,0,0],scale:[1f,1f,1f]}}
summon item_display ~ ~7 ~ {Tags:["blue.tr.completion.entity","blue.tr.completion.vex","blue.tr.completion.vex.sword"],interpolation_duration:6,item:{id:iron_sword,Count:1b},item_display:"fixed",view_range:10,transformation:{left_rotation:[0f,0f,-0.999f,0.036f],right_rotation:[0,0,0,1],translation:[4f,0f,0f],scale:[2f,2f,2f]}}
summon item_display ~ ~7 ~ {Tags:["blue.tr.completion.entity","blue.tr.completion.vex","blue.tr.completion.vex.sword"],Rotation:[120f,0f],interpolation_duration:6,item:{id:iron_sword,Count:1b},item_display:"fixed",view_range:10,transformation:{left_rotation:[0f,0f,-0.999f,0.036f],right_rotation:[0,0,0,1],translation:[4f,0f,0f],scale:[2f,2f,2f]}}
summon item_display ~ ~7 ~ {Tags:["blue.tr.completion.entity","blue.tr.completion.vex","blue.tr.completion.vex.sword"],Rotation:[240f,0f],interpolation_duration:6,item:{id:iron_sword,Count:1b},item_display:"fixed",view_range:10,transformation:{left_rotation:[0f,0f,-0.999f,0.036f],right_rotation:[0,0,0,1],translation:[4f,0f,0f],scale:[2f,2f,2f]}}
execute as @e[tag=blue.tr.completion.vex,distance=..24,type=item_display] unless score @s blue.id matches 1.. run scoreboard players operation @s blue.id = #.link blue.id
schedule function blue:tr/completion/z/loop 1t