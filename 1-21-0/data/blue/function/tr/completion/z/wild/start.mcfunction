execute if score #.tr.repeat_objective_completion blue.config matches 1 if score #.tr.wild_completed blue.config matches 1.. run scoreboard players operation #.tr.wild_completed blue.config = #.tr.objective_completion blue.config
execute unless score #.tr.wild_completed blue.config matches 1.. run scoreboard players operation #.tr.wild_completed blue.config = #.tr.objective_completion blue.config
effect give @e[distance=0.01..24,type=#blue:shared/peaceful] regeneration 3 0
particle falling_dust{block_state:azalea_leaves} ~ ~2 ~ 4 1.5 4 0 120
playsound entity.player.levelup player @a[distance=..50] ~ ~ ~ 2.5 0.8
playsound entity.parrot.ambient player @a[distance=..40] ~ ~ ~ 2 1
playsound entity.wolf.ambient player @a[distance=..40] ~ ~ ~ 2 1
playsound entity.cat.ambient player @a[distance=..40] ~ ~ ~ 2 1
particle spore_blossom_air ~ ~1.2 ~ 1.5 1.5 1.5 1 150
particle spore_blossom_air ~ ~1.2 ~ 6 3 6 1 150
particle happy_villager ~ ~1.5 ~ 5 2 5 0 110
scoreboard players operation #.link blue.id = @s blue.id
summon marker ~ ~ ~ {Tags:["blue.tr.completion.root","blue.tr.completion.entity","blue.tr.completion.wild"]}
execute as @e[tag=blue.tr.completion.wild,distance=..24,type=marker] unless score @s blue.id matches 1.. run scoreboard players operation @s blue.id = #.link blue.id
schedule function blue:tr/completion/z/loop 1t