tag @s add blue.tr.trim.bolt
execute if score #.tr.ownership_system blue.config matches 1 unless entity @s[tag=blue.tr.bolt] run return fail
attribute @s player.block_interaction_range modifier add blue:tr.trim 0.7 add_multiplied_total
attribute @s player.mining_efficiency modifier add blue:tr.trim 0.4 add_multiplied_total
attribute @s generic.step_height modifier add blue:tr.trim 0.6 add_multiplied_total
scoreboard players set @s blue.tr.current_trim 17
particle wax_on ~ ~1 ~ 0.4 0.2 0.4 0 8