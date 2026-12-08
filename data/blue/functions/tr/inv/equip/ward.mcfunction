scoreboard players set @s blue.tr.current_trim 14
execute if score #.tr.ownership_system blue.config matches 1 run scoreboard players set @s[tag=!blue.tr.ward] blue.tr.current_trim 0
execute if score @s blue.tr.current_trim matches 14 run particle dust 0 0.2 0.4 0.8 ~ ~1 ~ 0.45 0.3 0.45 0 10
tag @s add blue.tr.trim.ward
function blue:tr/inv/equip/setup
scoreboard players operation @s[scores={blue.tr.current_trim=14}] blue.tr.secondary_data = @s blue.health
scoreboard objectives add blue.tr.damage_blocked custom:damage_blocked_by_shield