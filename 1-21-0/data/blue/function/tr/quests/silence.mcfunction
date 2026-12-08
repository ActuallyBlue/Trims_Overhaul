advancement revoke @s only blue:tr/quests/silence_up req
execute if score #.tr.silence_completed blue.config matches 2 if entity @s[tag=!blue.tr.silence] run return fail
execute if score #.tr.silence_completed blue.config matches 3 if entity @s[tag=blue.tr.silence] run return fail
execute if score #.tr.require_unlock blue.config matches 1 if entity @s[advancements={blue:tr/tags={unlocked_silence=false}}] run return fail
execute if score #.tr.limit_owned_trims blue.config matches 1.. if entity @s[advancements={blue:tr/tags={trim_limit=true}}] run return fail
function blue:tr/completion/z/silence/start