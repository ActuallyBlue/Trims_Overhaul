scoreboard players operation @s blue.tr.walk /= #100 blue.misc
execute if score #.tr.require_unlock blue.config matches 1 if entity @s[advancements={blue:tr/tags={unlocked_wayfinder=false}}] run return fail
execute if score #.tr.limit_owned_trims blue.config matches 1.. if entity @s[tag=!blue.tr.wayfinder,advancements={blue:tr/tags={trim_limit=true}}] run return fail
scoreboard players operation @s blue.tr.blocks_walked += @s blue.tr.walk
title @s[scores={blue.tr.combat=0..}] actionbar [{"score":{"name":"@s","objective":"blue.tr.blocks_walked"},"color":"#F1FFC8"},{"text":"/","color":"gray"},{"score":{"name":"#.tr.wayfinder_task","objective":"blue.config"}}," ",{"translate":"blue.tr.blocks_walked","fallback":"Blocks Walked"}]
execute if score @s blue.tr.blocks_walked >= #.tr.wayfinder_task blue.config unless score #.tr.wayfinder_completed blue.config matches 1 at @s positioned ~ ~0.1 ~ run function blue:tr/completion/wayfinder
execute unless score #.tr.random_task_defender blue.config matches 0 if entity @s[tag=!blue.tr.rtd_cooldown,predicate=blue:r/10c] at @s run function blue:tr/tasks/rtd/wayfinder