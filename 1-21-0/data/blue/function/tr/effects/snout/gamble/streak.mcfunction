execute unless score @s blue.tr.primary_cooldown matches 1..25 run scoreboard players set @s blue.tr.trophy_data 0
title @s[scores={blue.tr.primary_cooldown=26..}] actionbar {"translate":"blue.tr.no_positive_streak","fallback":"Positive streak is temporarily disabled. Try again soon.","color":"gray"}
execute unless score @s blue.tr.primary_cooldown matches 26.. run scoreboard players add @s blue.tr.trophy_data 1
execute unless score @s blue.tr.primary_cooldown matches 26.. run scoreboard players set @s blue.tr.primary_cooldown 25
execute unless score @s blue.tr.trophy_data matches 7.. run return fail
execute if entity @s[advancements={blue:tr/tags={snout_trophy=false}},predicate=blue:shared/in_bastion] at @s run function blue:tr/effects/give_trophy
scoreboard players reset @s blue.tr.trophy_data
scoreboard players reset @s blue.tr.primary_cooldown
function blue:tr/effects/snout/gluttony/instant
particle wax_on ~ ~1 ~ 2 1.5 2 10 32