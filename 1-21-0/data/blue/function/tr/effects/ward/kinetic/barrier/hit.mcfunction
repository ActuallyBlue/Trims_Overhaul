execute store success score #.gamemode_temp blue.misc if entity @s[gamemode=survival]
execute if entity @s[gamemode=adventure] run scoreboard players set #.gamemode_temp blue.misc 2
particle enchanted_hit ~ ~1 ~ 0.3 0.4 0.3 0.1 6
gamemode creative
tp @s @s
tp @s ~ ~1000 ~
execute positioned ^ ^ ^-3 positioned ~ ~1001 ~ summon end_crystal run damage @s 1
execute if score #.temp blue.misc matches 801.. positioned ^ ^ ^-4 positioned ~ ~1001 ~ summon end_crystal run damage @s 1
execute if score #.temp blue.misc matches 1201.. positioned ^ ^ ^-5 positioned ~ ~1001 ~ summon end_crystal run damage @s 1
execute if score #.temp blue.misc matches 1601.. positioned ^ ^ ^-6 positioned ~ ~1001 ~ summon end_crystal run damage @s 1
execute if score #.temp blue.misc matches 2001.. positioned ^ ^ ^-7 positioned ~ ~1001 ~ summon end_crystal run damage @s 1
tp @s ~ ~ ~
execute if score #.gamemode_temp blue.misc matches 1 run gamemode survival
execute if score #.gamemode_temp blue.misc matches 2 run gamemode adventure
scoreboard players set #.temp0 blue.misc 0
execute if entity @s[tag=blue.tr.ward_trophy] as @a[scores={blue.tr.current_trim=14},advancements={blue:tr/tags={ward_trophy=false}},predicate=blue:shared/id_link,limit=1] at @s run function blue:tr/effects/give_trophy
execute if score #.temp blue.misc matches ..800 store success score #.temp0 blue.misc run damage @s 5 blue:tr/kinetic by @a[scores={blue.tr.current_trim=14},predicate=blue:shared/id_link,limit=1]
execute if score #.temp blue.misc matches 801..1200 store success score #.temp0 blue.misc run damage @s 9 blue:tr/kinetic by @a[scores={blue.tr.current_trim=14},predicate=blue:shared/id_link,limit=1]
execute if score #.temp blue.misc matches 1201..1600 store success score #.temp0 blue.misc run damage @s 13 blue:tr/kinetic by @a[scores={blue.tr.current_trim=14},predicate=blue:shared/id_link,limit=1]
execute if score #.temp blue.misc matches 1601..2000 store success score #.temp0 blue.misc run damage @s 17 blue:tr/kinetic by @a[scores={blue.tr.current_trim=14},predicate=blue:shared/id_link,limit=1]
execute if score #.temp blue.misc matches 2001.. store success score #.temp0 blue.misc run damage @s 21 blue:tr/kinetic by @a[scores={blue.tr.current_trim=14},predicate=blue:shared/id_link,limit=1]
execute if score #.temp0 blue.misc matches 0 run return fail
execute if score #.temp blue.misc matches ..800 run playsound item.shield.block player @a[distance=..20] ~ ~ ~ 1 0.8
execute if score #.temp blue.misc matches 801..1200 run playsound item.shield.block player @a[distance=..40] ~ ~ ~ 1.25 0.75
execute if score #.temp blue.misc matches 1201..1600 run playsound item.shield.block player @a[distance=..40] ~ ~ ~ 1.5 0.7
execute if score #.temp blue.misc matches 1601..2000 run playsound item.shield.block player @a[distance=..40] ~ ~ ~ 1.75 0.65
execute if score #.temp blue.misc matches 2001.. run playsound item.shield.block player @a[distance=..40] ~ ~ ~ 2 0.6
particle enchanted_hit ~ ~1 ~ 0.3 0.5 0.3 0.4 24