particle nautilus ~ ~1 ~ 3 2 3 0.35 1
execute if score #.60 blue.misc matches 50 run playsound block.conduit.ambient.short player @a[distance=..20] ~ ~ ~ 0.8 1.1
execute unless score #.20 blue.misc matches 15 run return fail
execute store result storage blue:trims temp.id int 1 run scoreboard players get @s blue.id
execute as @a[distance=..9] run function blue:tr/delayed/cmd/trust/define/player
effect give @a[distance=..8,tag=blue.tr.trusted_player] conduit_power 4 0
tag @a[tag=blue.tr.trusted_player] remove blue.tr.trusted_player