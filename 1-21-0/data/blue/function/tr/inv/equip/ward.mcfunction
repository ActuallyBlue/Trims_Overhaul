scoreboard players set @s blue.tr.current_trim 14
execute if score #.tr.ownership_system blue.config matches 1 run scoreboard players set @s[tag=!blue.tr.ward] blue.tr.current_trim 0
tag @s add blue.tr.trim.ward
function blue:tr/inv/equip/setup
scoreboard players operation @s[scores={blue.tr.current_trim=14}] blue.tr.secondary_data = @s blue.health
scoreboard objectives add blue.tr.damage_blocked custom:damage_blocked_by_shield