execute if score #.tr.repeat_objective_completion blue.config matches 1 if score #.tr.rib_completed blue.config matches 1.. run scoreboard players operation #.tr.rib_completed blue.config = #.tr.objective_completion blue.config
execute unless score #.tr.rib_completed blue.config matches 1.. run scoreboard players operation #.tr.rib_completed blue.config = #.tr.objective_completion blue.config
playsound entity.generic.explode player @s[distance=20..] ~ ~ ~ 0 0.8 1
playsound entity.ghast.shoot player @s[distance=20..] ~ ~ ~ 0 0.5 1
playsound entity.generic.explode player @a[distance=..40] ~ ~ ~ 2 0.8
playsound entity.blaze.shoot player @a[distance=..32] ~ ~ ~ 1.5 1
playsound entity.blaze.shoot player @a[distance=..40] ~ ~ ~ 2 0.5
playsound entity.ghast.shoot player @a[distance=..40] ~ ~ ~ 2 0.6
particle soul_fire_flame ~ ~1.5 ~ 0.5 0.5 0.5 0.3 100 force
particle smoke ~ ~1.5 ~ 0.6 0.5 0.6 0.1 80 force
particle lava ~ ~1 ~ 0.65 0.5 0.65 0 48 force
particle flame ~ ~1 ~ 0 0.2 0 0.2 128 force
particle ash ~ ~2 ~ 3 2 3 0 120
scoreboard players operation #.link blue.id = @s blue.id
summon item_display ~ ~1.6 ~ {Tags:["blue.tr.completion.root","blue.tr.completion.entity","blue.tr.completion.rib"],brightness:{block:15,sky:15},view_range:10f,interpolation_duration:40,teleport_duration:3,item:{id:rib_armor_trim_smithing_template,Count:1b},transformation:{left_rotation:[0,0,0,1],right_rotation:[0,0,0,1],translation:[0,0,0],scale:[0.2f,0.2f,0.2f]},Glowing:1b,glow_color_override:15162894}
execute as @e[tag=blue.tr.completion.rib,distance=..24,type=item_display] unless score @s blue.id matches 1.. run scoreboard players operation @s blue.id = #.link blue.id
schedule function blue:tr/completion/z/loop 1t