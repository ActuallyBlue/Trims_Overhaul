execute store success score #.gamemode_temp blue.misc if entity @s[gamemode=survival]
execute if entity @s[gamemode=adventure] run scoreboard players set #.gamemode_temp blue.misc 2
gamemode creative
tp @s ~ ~1000 ~
execute positioned ^ ^ ^-1.6 positioned ~ ~1002 ~ summon end_crystal run damage @s 1
execute positioned ^ ^ ^-1.6 positioned ~ ~1002 ~ summon end_crystal run damage @s 1
tp @s ~ ~0.5 ~
playsound entity.player.attack.knockback player @a[distance=..20] ~ ~ ~ 0.5
execute if score #.gamemode_temp blue.misc matches 1 run return run gamemode survival
execute if score #.gamemode_temp blue.misc matches 2 run gamemode adventure