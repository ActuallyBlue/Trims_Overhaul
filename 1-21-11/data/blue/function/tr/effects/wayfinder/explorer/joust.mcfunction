advancement revoke @s only blue:tr/ability/joust req
execute if score @s blue.tr.secondary_data matches 50..74 run return run title @s actionbar {"translate":"blue.tr.joust_fail","fallback":"Explorer wasn't high enough charge to activate Joust","italic":true,"color":"gray"}
scoreboard players set @s blue.tr.secondary_data -10
playsound item.spear.lunge_1 player @a[distance=..50] ~ ~ ~ 2.5 0.5
particle cloud ~ ~1 ~ 0.2 0.5 0.2 0.2 16
effect give @s speed 1 20