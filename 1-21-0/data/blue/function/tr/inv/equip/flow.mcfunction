scoreboard players set @s blue.tr.current_trim 18
execute if score #.tr.ownership_system blue.config matches 1 run scoreboard players set @s[tag=!blue.tr.flow] blue.tr.current_trim 0
tag @s add blue.tr.trim.flow
function blue:tr/inv/equip/setup
execute if score @s blue.tr.current_trim matches 0 run return fail
attribute @s generic.attack_knockback modifier add blue:tr.trim 0.5 add_value
attribute @s generic.fall_damage_multiplier modifier add blue:tr.trim -0.1 add_value
attribute @s generic.safe_fall_distance modifier add blue:tr.trim 4 add_value
attribute @s generic.gravity modifier add blue:tr.trim -0.03 add_value
particle white_smoke ~ ~0.1 ~ 0.3 0 0.3 0.05 6