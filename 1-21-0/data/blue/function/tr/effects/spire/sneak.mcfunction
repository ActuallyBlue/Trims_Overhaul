advancement revoke @s only blue:tr/tags not_sneaking
execute if predicate blue:shared/on_ground run return fail
effect give @s slow_falling 1 0 true
execute unless score @s blue.tr.secondary_cooldown matches 1.. run return run function blue:tr/effects/spire/guidance
execute if score @s blue.tr.secondary_cooldown matches 1.. run function blue:tr/effects/display_secondary_cooldown