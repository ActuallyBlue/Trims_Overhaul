execute if score @s blue.tr.primary_data matches -1 run function blue:tr/effects/vex/lunge/available
execute unless score @s blue.tr.primary_data matches ..-188 if predicate blue:shared/is_sneaking unless score @s blue.tr.primary_data matches -2.. run function blue:tr/effects/vex/lunge/display
execute unless score @s blue.tr.primary_data matches ..-188 run return 0
execute if entity @s[tag=blue.tr.vex.isolated_lunge] positioned ~-0.9 ~-0.25 ~-0.9 as @e[type=!#blue:shared/peaceful,tag=!smithed.strict,dx=0.8,dy=1.5,dz=0.8,tag=!blue.tr.current_tick] at @s run function blue:tr/effects/vex/lunge/isolated_slash
execute unless entity @s[tag=blue.tr.vex.isolated_lunge] positioned ~-0.75 ~-0.25 ~-0.75 as @e[type=!#blue:shared/peaceful,tag=!smithed.strict,dx=0.5,dy=1.5,dz=0.5,tag=!blue.tr.current_tick] at @s run function blue:tr/effects/vex/lunge/slash
execute if entity @s[tag=blue.tr.vex.isolated_lunge] run particle dust 0.81 0.78 0.65 1 ~ ~0.7 ~ 0.25 0.2 0.25 0 3
particle dust 0.81 0.78 0.65 1 ~ ~0.8 ~ 0.25 0.2 0.25 0 3
execute if score @s blue.tr.primary_data matches -188.. run tag @s remove blue.tr.vex.isolated_lunge