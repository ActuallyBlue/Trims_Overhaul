advancement revoke @s only blue:tr/quests/shaper req
advancement revoke @s only blue:tr/quests/shaper_multi
execute if score #.tr.shaper_completed blue.config matches 2 if entity @s[tag=!blue.tr.shaper] run return fail
execute if score #.tr.shaper_completed blue.config matches 3 if entity @s[tag=blue.tr.shaper] run return fail
execute if score #.tr.require_unlock blue.config matches 1 if entity @s[advancements={blue:tr/tags={unlocked_shaper=false}}] run return fail
execute if score #.tr.limit_owned_trims blue.config matches 1.. if entity @s[advancements={blue:tr/tags={trim_limit=true}}] run return fail
function blue:tr/completion/z/shaper/start