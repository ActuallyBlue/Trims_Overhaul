tag @s add blue.tr.current_tick
execute if score @s blue.tr.primary_cooldown matches 1.. run function blue:tr/effects/primary_cooldown
execute if score @s blue.tr.secondary_cooldown matches 1.. run function blue:tr/effects/secondary_cooldown
execute if entity @s[tag=blue.tr.trim.sentry] run function blue:tr/effects/sentry/main
execute if entity @s[tag=blue.tr.trim.shaper] run function blue:tr/effects/shaper/main
execute if entity @s[tag=blue.tr.trim.silence] run function blue:tr/effects/silence/main
execute if entity @s[tag=blue.tr.trim.snout] run function blue:tr/effects/snout/main
execute if entity @s[tag=blue.tr.trim.spire] run function blue:tr/effects/spire/main
execute if entity @s[tag=blue.tr.trim.tide] run function blue:tr/effects/tide/main
tag @s remove blue.tr.current_tick