scoreboard players set @s blue.tr.current_trim 2
execute if score #.tr.ownership_system blue.config matches 1 run scoreboard players set @s[tag=!blue.tr.dune] blue.tr.current_trim 0
tag @s add blue.tr.trim.dune
function blue:tr/inv/equip/setup
scoreboard objectives add blue.tr.mined_sand mined:sand