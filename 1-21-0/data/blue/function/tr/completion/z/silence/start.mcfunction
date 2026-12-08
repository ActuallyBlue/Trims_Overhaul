execute if score #.tr.repeat_objective_completion blue.config matches 1 if score #.tr.silence_completed blue.config matches 1.. run scoreboard players operation #.tr.silence_completed blue.config = #.tr.objective_completion blue.config
execute unless score #.tr.silence_completed blue.config matches 1.. run scoreboard players operation #.tr.silence_completed blue.config = #.tr.objective_completion blue.config
stopsound @a[distance=..40]
particle sculk_soul ~ ~1.2 ~ 0.1 0.1 0.1 0.2 140 force
particle sculk_charge_pop ~ ~1.2 ~ 0.1 0.1 0.1 0.3 140
playsound block.sculk_shrieker.shriek player @a[distance=..40] ~ ~ ~ 2 1.5
execute positioned ^ ^ ^3 run particle sculk_soul ~ ~1 ~ 0.6 1 0.6 0 32
scoreboard players operation #.link blue.id = @s blue.id
summon marker ~ ~ ~ {Tags:["blue.tr.completion.root","blue.tr.completion.entity","blue.tr.completion.silence"]}
execute as @e[tag=blue.tr.completion.silence,distance=..24,type=marker] unless score @s blue.id matches 1.. run scoreboard players operation @s blue.id = #.link blue.id
schedule function blue:tr/completion/z/loop 1t