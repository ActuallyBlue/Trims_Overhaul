advancement revoke @s only blue:tr/tasks/sentry req
execute if score #.tr.sentry_completed blue.config matches 2 if entity @s[tag=!blue.tr.sentry] run return fail
execute if score #.tr.sentry_completed blue.config matches 3 if entity @s[tag=blue.tr.sentry] run return fail
execute if score #.tr.require_unlock blue.config matches 1 if entity @s[advancements={blue:tr/tags={unlocked_sentry=false}}] run return fail
execute if score #.tr.limit_owned_trims blue.config matches 1.. if entity @s[advancements={blue:tr/tags={trim_limit=true}}] run return fail
execute if entity @s[advancements={blue:tr/blacklist={sentry=true}}] run return fail
scoreboard players add @s blue.tr.raids_won 1
title @s actionbar [{"score":{"name":"@s","objective":"blue.tr.raids_won"},"color":"#4B885B"},{"text":"/","color":"gray"},{"score":{"name":"#.tr.sentry_task","objective":"blue.config"}}," ",{"translate":"stat.minecraft.raid_win"}]
execute if score @s blue.tr.raids_won >= #.tr.sentry_task blue.config unless score #.tr.sentry_completed blue.config matches 1 positioned ~ ~0.1 ~ run function blue:tr/completion/sentry
execute unless score #.tr.random_task_defender blue.config matches 0 if entity @s[tag=!blue.tr.rtd_cooldown,predicate=blue:r/10c] run function blue:tr/tasks/rtd/sentry