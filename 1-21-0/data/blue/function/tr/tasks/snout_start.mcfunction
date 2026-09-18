advancement revoke @s only blue:tr/tasks/snout
execute if score #.tr.snout_completed blue.config matches 2 unless entity @s[tag=blue.tr.snout] run return fail
execute if score #.tr.snout_completed blue.config matches 3 if entity @s[tag=blue.tr.snout] run return fail
execute if score #.tr.require_unlock blue.config matches 1 if entity @s[advancements={blue:tr/tags={unlocked_snout=false}}] run return fail
execute if score #.tr.limit_owned_trims blue.config matches 1.. if entity @s[advancements={blue:tr/tags={trim_limit=true}}] run return fail
schedule function blue:tr/tasks/snout_delay 6s append
scoreboard players add @s blue.tr.pre_barter 1