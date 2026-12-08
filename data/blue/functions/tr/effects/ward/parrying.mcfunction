scoreboard players add @s blue.tr.primary_data 1
scoreboard players set @s[scores={blue.tr.primary_data=1}] blue.tr.damage_blocked 0
advancement revoke @s[scores={blue.tr.primary_data=1}] only blue:tr/tags blocked_hit
execute if score @s blue.tr.fourth_data matches 1.. run scoreboard players set @s blue.tr.primary_data 100
execute if score @s blue.tr.fourth_data matches 1.. run return 0
execute if entity @s[advancements={blue:tr/tags={blocked_hit=false}}] run return 0
execute on attacker run damage @s 24 player_attack by @a[tag=blue.tr.current_tick,distance=..1,limit=1]
execute on attacker run effect give @s slowness 2 2 true
execute on attacker run effect give @s weakness 2 9
execute on attacker run effect give @s weakness 6 0
scoreboard players add @s blue.tr.damage_blocked 100
execute if biome ~ ~ ~ deep_dark run scoreboard players add @s blue.tr.damage_blocked 200
scoreboard players operation @s blue.tr.damage_blocked *= #3 blue.misc
execute if entity @s[advancements={blue:tr/tags={ward_trophy=false}},scores={blue.tr.damage_blocked=2000..}] run playsound entity.goat.ram_impact player @a[distance=..20] ~ ~ ~ 1 0.5
execute if entity @s[advancements={blue:tr/tags={ward_trophy=false}},scores={blue.tr.damage_blocked=2000..}] on attacker run tag @s add blue.tr.ward_trophy
execute if entity @s[advancements={blue:tr/tags={ward_trophy=false}},scores={blue.tr.damage_blocked=2000..}] run schedule function blue:tr/effects/ward/remove_tag 5s
scoreboard players set @s blue.tr.primary_data 200
scoreboard players set @s blue.tr.fourth_data 200
execute on attacker run playsound block.piston.contract player @s[distance=16..] 0 0 0 0 2 0.6
execute on attacker run playsound block.anvil.land player @s[distance=16..] 0 0 0 0 2 0.5
playsound block.piston.contract player @a[distance=..20] ~ ~ ~ 1 2
playsound block.anvil.land player @a[distance=..20] ~ ~ ~ 1 0.8
effect clear @s slowness