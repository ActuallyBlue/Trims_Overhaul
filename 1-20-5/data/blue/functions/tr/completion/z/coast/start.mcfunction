execute if score #.tr.repeat_objective_completion blue.config matches 1 if score #.tr.coast_completed blue.config matches 1.. run scoreboard players operation #.tr.coast_completed blue.config = #.tr.objective_completion blue.config
execute unless score #.tr.coast_completed blue.config matches 1.. run scoreboard players operation #.tr.coast_completed blue.config = #.tr.objective_completion blue.config
particle falling_dust{block_state:brain_coral_block} ~ ~1 ~ 1.5 1 1.5 0 60 force
particle falling_dust{block_state:tube_coral_block} ~ ~1 ~ 1.5 1 1.5 0 80 force
particle falling_dust{block_state:fire_coral_block} ~ ~1 ~ 1.5 1 1.5 0 60 force
playsound item.brush.brushing.sand.complete player @a[distance=..40] ~ ~ ~ 2 0.5
playsound entity.puffer_fish.death player @a[distance=..32] ~ ~ ~ 1.5 1.5
playsound block.conduit.activate player @a[distance=..40] ~ ~ ~ 2 1
playsound block.conduit.activate player @a[distance=..40] ~ ~ ~ 2 1
playsound entity.cod.death player @a[distance=..32] ~ ~ ~ 1.5 1.5
particle bubble_pop ~ ~0.5 ~ 0.2 0.2 0.2 3 220 force
particle fishing ~ ~ ~ 1.5 0.5 1.5 0 150
particle white_ash ~ ~0.5 ~ 2 1.5 2 0 140
particle nautilus ~ ~1.5 ~ 1 1 1 2 120
scoreboard players operation #.link blue.id = @s blue.id
summon item_display ~ ~ ~ {Tags:["blue.tr.completion.root","blue.tr.completion.entity","blue.tr.completion.coast"],interpolation_duration:10,teleport_duration:15,item:{id:heart_of_the_sea},billboard:"center",view_range:10,transformation:{left_rotation:[0,0,0,1],right_rotation:[0,0,0,1],translation:[0f,0f,0f],scale:[0.3f,0.3f,0.3f]}}
execute as @e[tag=blue.tr.completion.coast,distance=..24,type=item_display] unless score @s blue.id matches 1.. run scoreboard players operation @s blue.id = #.link blue.id
schedule function blue:tr/completion/z/loop 1t
execute if block ~ ~ ~ crafting_table run fill ~ ~ ~ ~ ~ ~ air destroy