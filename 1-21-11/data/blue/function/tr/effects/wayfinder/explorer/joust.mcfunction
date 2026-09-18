advancement revoke @s only blue:tr/ability/joust req
scoreboard players set @s blue.tr.secondary_data -10
playsound item.spear.lunge_1 player @a[distance=..50] ~ ~ ~ 2.5 0.5
particle cloud ~ ~1 ~ 0.2 0.5 0.2 0.2 8
effect give @s speed 1 16