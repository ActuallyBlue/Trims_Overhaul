scoreboard players set @s blue.tr.current_trim 9
execute if score #.tr.ownership_system blue.config matches 1 run scoreboard players set @s[tag=!blue.tr.silence] blue.tr.current_trim 0
execute if score @s blue.tr.current_trim matches 9 run particle sculk_charge_pop ~ ~1 ~ 0.4 0.4 0.4 0 9
tag @s add blue.tr.trim.silence
function blue:tr/inv/equip/setup
team add blue.tr.silence