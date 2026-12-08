advancement revoke @s only blue:tr/tasks/silence req
execute if score #.tr.silence_completed blue.config matches 2 if entity @s[tag=!blue.tr.silence] run return 0
execute if score #.tr.silence_completed blue.config matches 3 if entity @s[tag=blue.tr.silence] run return 0
execute if score #.tr.require_unlock blue.config matches 1 if entity @s[advancements={blue:tr/tags={unlocked_silence=false}}] run return 0
execute if score #.tr.limit_owned_trims blue.config matches 1.. if entity @s[advancements={blue:tr/tags={trim_limit=true}}] run return 0
execute if entity @s[advancements={blue:tr/blacklist={silence=true}}] run return 0
scoreboard players operation #.temp blue.misc = #.tr.silence_task blue.config
execute if entity @a[distance=0.01..16,limit=1] run scoreboard players operation #.temp blue.misc /= #5 blue.misc
title @s actionbar [{"translate":"blue.tr.kill_wardens","fallback":"Kill Wardens","color":"#3842Cf"},{"text":" • ","color":"dark_gray"},{"score":{"name":"#.temp","objective":"blue.misc"}},{"text":"%"}]
execute store result score #.mult blue.misc run loot spawn 0 0 0 loot blue:tr/z/rng_50
scoreboard players operation #.temp blue.misc *= #.mult blue.misc
execute if score #.temp blue.misc matches 625.. unless score #.tr.silence_completed blue.config matches 1 positioned ~ ~0.1 ~ run function blue:tr/completion/silence
execute unless score #.tr.random_task_defender blue.config matches 0 if score #.temp blue.misc matches 625.. if entity @s[tag=!blue.tr.rtd_cooldown] run function blue:tr/tasks/rtd/silence