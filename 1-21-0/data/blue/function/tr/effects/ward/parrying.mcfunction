scoreboard players add @s blue.tr.primary_data 1
execute if score @s blue.tr.primary_data matches 1 run advancement revoke @s only blue:tr/tags blocked_hit
execute if score @s blue.tr.primary_data matches 1 run scoreboard players set @s blue.tr.damage_blocked 0
execute if score @s blue.tr.fourth_data matches 1.. run return fail
scoreboard players set @s blue.tr.fourth_data 60
execute if entity @s[advancements={blue:tr/tags={blocked_hit=false}}] run return fail
scoreboard players set @s blue.tr.fourth_data 200
execute on attacker run damage @s 24 player_attack by @a[tag=blue.tr.current_tick,distance=..1,limit=1]
execute on attacker run effect give @s slowness 2 2 true
execute on attacker run effect give @s weakness 2 9
execute on attacker run effect give @s weakness 6 0
scoreboard players add @s blue.tr.damage_blocked 1000
scoreboard players set @s blue.tr.primary_data 100
execute on attacker run playsound block.piston.contract player @s[distance=16..] 0 0 0 0 2 0.6
execute on attacker run playsound block.anvil.land player @s[distance=16..] 0 0 0 0 2 0.5
playsound block.piston.contract player @a[distance=..20] ~ ~ ~ 1 2
playsound block.anvil.land player @a[distance=..20] ~ ~ ~ 1 0.8
effect clear @s slowness