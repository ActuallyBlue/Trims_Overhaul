scoreboard players set @s blue.tr.current_trim 10
execute if score #.tr.ownership_system blue.config matches 1 run scoreboard players set @s[tag=!blue.tr.snout] blue.tr.current_trim 0
execute if score @s blue.tr.current_trim matches 10 run particle block{block_state:raw_gold_block} ~ ~1 ~ 0.4 0.4 0.4 0 5
tag @s add blue.tr.trim.snout
function blue:tr/inv/equip/setup