scoreboard players set @s blue.tr.current_trim 7
execute if score #.tr.ownership_system blue.config matches 1 run scoreboard players set @s[tag=!blue.tr.sentry] blue.tr.current_trim 0
tag @s add blue.tr.trim.sentry
function blue:tr/inv/equip/setup