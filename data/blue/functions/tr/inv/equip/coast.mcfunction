scoreboard players set @s blue.tr.current_trim 1
execute if score #.tr.ownership_system blue.config matches 1 run scoreboard players set @s[tag=!blue.tr.coast] blue.tr.current_trim 0
tag @s add blue.tr.trim.coast
function blue:tr/inv/equip/setup
scoreboard objectives add blue.tr.salmon_cooldown dummy