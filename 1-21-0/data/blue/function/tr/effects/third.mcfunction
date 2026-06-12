tag @s add blue.tr.current_tick
execute if score @s blue.tr.primary_cooldown matches 1.. run function blue:tr/effects/primary_cooldown
execute if score @s blue.tr.secondary_cooldown matches 1.. run function blue:tr/effects/secondary_cooldown
execute if entity @s[tag=blue.tr.trim.vex] run function blue:tr/effects/vex/main
execute if entity @s[tag=blue.tr.trim.ward] run function blue:tr/effects/ward/main
execute if entity @s[tag=blue.tr.trim.wayfinder] run function blue:tr/effects/wayfinder/main
execute if entity @s[tag=blue.tr.trim.wild] run function blue:tr/effects/wild/main
execute if entity @s[tag=blue.tr.trim.bolt] run function blue:tr/effects/bolt/main
execute if entity @s[tag=blue.tr.trim.flow] run function blue:tr/effects/flow/main
tag @s remove blue.tr.current_tick