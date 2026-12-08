execute at @s[advancements={blue:tr/tags={wayfinder_trophy=false}}] run function blue:tr/effects/give_trophy
execute positioned as @s run particle firework ~ ~1 ~ 0.3 0.4 0.3 0.4 48
scoreboard players set @s blue.tr.secondary_data 75
scoreboard players set @s blue.tr.trophy_data 4
particle firework ~ ~1 ~ 0.3 0.4 0.3 0.4 48