attribute @s generic.gravity modifier remove blue:tr.trial_chambers
execute if predicate blue:shared/in_trial_chambers run attribute @s generic.gravity modifier add blue:tr.trial_chambers -0.01 add_value
effect give @s wind_charged 2 50 true
execute unless block ^ ^ ^ water run return run tag @s add blue.tr.flow.out_water
effect give @s[tag=blue.tr.flow.out_water] water_breathing 8 0 true
tag @s[tag=blue.tr.flow.out_water] remove blue.tr.flow.out_water