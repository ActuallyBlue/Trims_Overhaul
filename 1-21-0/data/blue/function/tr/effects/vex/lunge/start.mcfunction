advancement revoke @s only blue:tr/not_sneaking req
scoreboard players set @s blue.tr.primary_data -202
execute store success score #.gamemode_temp blue.misc if entity @s[gamemode=survival]
execute if entity @s[gamemode=adventure] run scoreboard players set #.gamemode_temp blue.misc 2
execute store success score #.temp0 blue.misc if predicate blue:shared/on_ground
tp @s @s
gamemode creative
tp @s ~ ~1000 ~
execute if score #.temp0 blue.misc matches 1 positioned ^ ^ ^-3.5 positioned ~ ~1001.5 ~ summon end_crystal run damage @s 1
execute if entity @s[tag=blue.tr.vex.isolated] rotated ~ -12 positioned ^ ^ ^-6.5 positioned ~ ~1001.5 ~ summon end_crystal run damage @s 1
execute positioned ^ ^ ^-2.5 positioned ~ ~1001.5 ~ summon end_crystal run damage @s 1
tp @s ~ ~ ~
execute if score #.gamemode_temp blue.misc matches 1 run gamemode survival
execute if score #.gamemode_temp blue.misc matches 2 run gamemode adventure
execute if entity @s[tag=!blue.tr.vex.isolated] run return run playsound entity.vex.charge player @a[distance=..40] ~ ~ ~ 2 1.5
execute if entity @s[tag=blue.tr.vex.isolated] run playsound entity.vex.charge player @a[distance=..50] ~ ~ ~ 2.5 1
tag @s[tag=!blue.tr.vex.isolated] remove blue.tr.vex.isolated_lunge
tag @s[tag=blue.tr.vex.isolated] add blue.tr.vex.isolated_lunge