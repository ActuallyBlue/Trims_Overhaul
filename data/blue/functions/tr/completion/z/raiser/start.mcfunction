execute if score #.tr.repeat_objective_completion blue.config matches 1 if score #.tr.raiser_completed blue.config matches 1.. run scoreboard players operation #.tr.raiser_completed blue.config = #.tr.objective_completion blue.config
execute unless score #.tr.raiser_completed blue.config matches 1.. run scoreboard players operation #.tr.raiser_completed blue.config = #.tr.objective_completion blue.config
function blue:tr/completion/z/raiser/rainbow
playsound block.enchantment_table.use player @a[distance=..50] ~ ~ ~ 2.5 0.6
particle instant_effect ~ ~ ~ 1 1 1 0.2 90
particle enchant ~ ~1 ~ 0.2 0.3 0.2 4 120
scoreboard players operation #.link blue.id = @s blue.id
summon item_display ~ ~ ~ {Tags:["blue.tr.completion.root","blue.tr.completion.entity","blue.tr.completion.raiser"],brightness:{block:13,sky:13},view_range:10,start_interpolation:0,interpolation_duration:13,teleport_duration:3,item:{id:raiser_armor_trim_smithing_template,Count:1b},transformation:{left_rotation:[0,0,0,1],right_rotation:[0,0,0,1],translation:[0,0,0],scale:[0.1f,0.1f,0.1f]}}
execute as @e[tag=blue.tr.completion.raiser,distance=..24,type=item_display] unless score @s blue.id matches 1.. run scoreboard players operation @s blue.id = #.link blue.id
schedule function blue:tr/completion/z/loop 1t