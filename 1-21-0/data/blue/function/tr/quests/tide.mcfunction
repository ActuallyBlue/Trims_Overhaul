advancement revoke @s only blue:tr/quests/tide_guardian
execute if score #.tr.tide_completed blue.config matches 2 if entity @s[tag=!blue.tr.tide] run return fail
execute if score #.tr.tide_completed blue.config matches 3 if entity @s[tag=blue.tr.tide] run return fail
execute if score #.tr.require_unlock blue.config matches 1 if entity @s[advancements={blue:tr/tags={unlocked_tide=false}}] run return fail
execute if score #.tr.limit_owned_trims blue.config matches 1.. if entity @s[advancements={blue:tr/tags={trim_limit=true}}] run return fail
execute unless entity @e[type=elder_guardian,distance=..64,limit=1] positioned ^ ^ ^1.5 rotated ~ 0 positioned ^ ^1 ^1 run function blue:tr/completion/z/tide/start