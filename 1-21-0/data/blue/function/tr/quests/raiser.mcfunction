advancement revoke @s only blue:tr/quests/raiser
execute if score #.tr.raiser_completed blue.config matches 2 if entity @s[tag=!blue.tr.raiser] run return fail
execute if score #.tr.raiser_completed blue.config matches 3 if entity @s[tag=blue.tr.raiser] run return fail
execute if score #.tr.require_unlock blue.config matches 1 if entity @s[advancements={blue:tr/tags={unlocked_raiser=false}}] run return fail
execute if score #.tr.limit_owned_trims blue.config matches 1.. if entity @s[advancements={blue:tr/tags={trim_limit=true}}] run return fail
execute rotated ~ 0 positioned ^ ^1 ^5 run function blue:tr/completion/z/raiser/start