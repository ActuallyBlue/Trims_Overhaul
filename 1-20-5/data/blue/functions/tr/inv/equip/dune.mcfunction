scoreboard players set @s blue.tr.current_trim 2
execute if score #.tr.ownership_system blue.config matches 1 run scoreboard players set @s[tag=!blue.tr.dune] blue.tr.current_trim 0
execute if score @s blue.tr.current_trim matches 2 run particle falling_dust{block_state:sand} ~ ~1.1 ~ 0.4 0.4 0.4 0 12
tag @s add blue.tr.trim.dune
function blue:tr/inv/equip/setup
scoreboard objectives add blue.tr.mined_sand mined:sand