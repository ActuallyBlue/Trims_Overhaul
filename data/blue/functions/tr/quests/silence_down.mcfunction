execute if score #.tr.silence_completed blue.config matches 2 if entity @s[tag=!blue.tr.silence] run advancement revoke @s only blue:tr/quests/silence_down
execute if score #.tr.silence_completed blue.config matches 2 if entity @s[tag=!blue.tr.silence] run return 0
execute if score #.tr.silence_completed blue.config matches 3 if entity @s[tag=blue.tr.silence] run advancement revoke @s only blue:tr/quests/silence_down
execute if score #.tr.silence_completed blue.config matches 3 if entity @s[tag=blue.tr.silence] run return 0
execute if score #.tr.require_unlock blue.config matches 1 if entity @s[advancements={blue:tr/tags={unlocked_silence=false}}] run advancement revoke @s only blue:tr/quests/silence_down
execute if score #.tr.require_unlock blue.config matches 1 if entity @s[advancements={blue:tr/tags={unlocked_silence=false}}] run return 0
execute if score #.tr.limit_owned_trims blue.config matches 1.. if entity @s[advancements={blue:tr/tags={trim_limit=true}}] run advancement revoke @s only blue:tr/quests/silence_down
execute if score #.tr.limit_owned_trims blue.config matches 1.. if entity @s[advancements={blue:tr/tags={trim_limit=true}}] run return 0
tellraw @s {"translate":"blue.tr.silence_quest_info","fallback":" Reinforced Warden conquered, its echo fleeing to the surface","color":"#1643be","italic":true}
execute anchored eyes run particle sculk_soul ^ ^ ^3 0.1 0.1 0.1 1 32 force
playsound block.sculk_shrieker.shriek player @a[distance=..20] ~ ~ ~ 1 2