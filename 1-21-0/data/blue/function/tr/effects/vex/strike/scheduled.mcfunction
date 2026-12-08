scoreboard players set @s blue.tr.primary_data -2
execute if items entity @s weapon #axes run scoreboard players add @s blue.tr.trophy_data 1
execute if entity @s[advancements={blue:tr/tags={vex_trophy=false}},scores={blue.tr.trophy_data=6..}] run function blue:tr/effects/give_trophy