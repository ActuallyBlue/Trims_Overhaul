execute if score #.tr.repeat_objective_completion blue.config matches 1 if score #.tr.host_completed blue.config matches 1.. run scoreboard players operation #.tr.host_completed blue.config = #.tr.objective_completion blue.config
execute unless score #.tr.host_completed blue.config matches 1.. run scoreboard players operation #.tr.host_completed blue.config = #.tr.objective_completion blue.config
effect give @e[distance=0.01..16,type=#blue:tr/host_allies] regeneration 5 1
playsound entity.evoker.cast_spell player @a[distance=..40] ~ ~ ~ 2 1.2
playsound entity.villager.yes player @a[distance=..40] ~ ~ ~ 2 1
scoreboard players operation #.link blue.id = @s blue.id
summon marker ~ ~ ~ {Tags:["blue.tr.completion.root","blue.tr.completion.entity","blue.tr.completion.host"]}
execute as @e[tag=blue.tr.completion.host,distance=..24,type=marker] unless score @s blue.id matches 1.. run scoreboard players operation @s blue.id = #.link blue.id
schedule function blue:tr/completion/z/loop 1t