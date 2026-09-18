tag @s remove blue.tr.wild.placing
scoreboard players reset @s blue.tr.primary_data
scoreboard players add @s blue.tr.secondary_data 1
title @s actionbar [{"translate":"blue.gap.1","fallback":""},{"text":"        ||||||||||||||||||||","color":"green"},{"translate":" (%s/%s)","color":"dark_gray","with":[{"score":{"name":"@s","objective":"blue.tr.secondary_data"}},{"score":{"name":"#.wild.trap_limit","objective":"blue.config"}}]}]
execute if score @s blue.tr.secondary_data > #.wild.trap_limit blue.config as @e[tag=blue.tr.wild.trap,sort=furthest,limit=1,type=marker] at @s positioned ~ ~1.25 ~ run function blue:tr/effects/wild/trap/broken
summon marker ~ ~-1.25 ~ {Tags:["blue.tr.wild.trap"]}
scoreboard players operation #.link blue.id = @s blue.id
execute positioned ~ ~-1.25 ~ as @e[tag=blue.tr.wild.trap,type=marker,distance=..1] unless score @s blue.id matches 1.. run scoreboard players operation @s blue.id = #.link blue.id
particle falling_spore_blossom ~ ~0.5 ~ 0.4 0.05 0.4 0 64
particle composter ~ ~0.25 ~ 0.2 0.05 0.2 0 16
playsound block.grass.place block @s ~ ~ ~ 0.8 0.8
scoreboard players set @s blue.tr.primary_cooldown 60