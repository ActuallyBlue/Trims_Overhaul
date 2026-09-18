execute if block ~ ~-0.5 ~ #replaceable if score @s blue.tr.secondary_cooldown matches 1.. run function blue:tr/effects/display_secondary_cooldown
execute if block ~ ~-0.5 ~ #replaceable unless score @s blue.tr.secondary_cooldown matches 1.. run function blue:tr/effects/spire/guidance
execute if block ~ ~-0.5 ~ #replaceable run effect give @s slow_falling 1 0 true
execute unless predicate blue:shared/out_of_world if score @s blue.tr.secondary_cooldown matches 1.. run function blue:tr/effects/display_secondary_cooldown
execute unless predicate blue:shared/out_of_world unless score @s blue.tr.secondary_cooldown matches 1.. run function blue:tr/effects/spire/guidance
execute unless predicate blue:shared/out_of_world run effect give @s slow_falling 1 0 true
advancement revoke @s only blue:tr/tags not_sneaking