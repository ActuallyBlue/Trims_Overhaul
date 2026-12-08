execute store success score #.gamemode_temp blue.misc if entity @s[gamemode=survival]
execute if entity @s[gamemode=adventure] run scoreboard players set #.gamemode_temp blue.misc 2
gamemode creative
tp @s ~ ~1000 ~
execute store result score #.temp blue.misc run loot spawn 0 0 0 loot blue:tr/z/rng_12
scoreboard players remove #.temp blue.misc 1
scoreboard players operation #.temp blue.misc /= #3 blue.misc
execute if score #.temp blue.misc matches 1 positioned ~1 ~1001 ~ summon end_crystal run damage @s 1
execute if score #.temp blue.misc matches 2 positioned ~ ~1001 ~1 summon end_crystal run damage @s 1
execute if score #.temp blue.misc matches 3 positioned ~ ~1001 ~-1 summon end_crystal run damage @s 1
execute if score #.temp blue.misc matches 4 positioned ~-1 ~1001 ~ summon end_crystal run damage @s 1
execute if score #.temp blue.misc matches 1 unless predicate blue:r/20c positioned ~1 ~1001 ~1 summon end_crystal run damage @s 1
execute if score #.temp blue.misc matches 2 unless predicate blue:r/20c positioned ~-1 ~1001 ~1 summon end_crystal run damage @s 1
execute if score #.temp blue.misc matches 3 unless predicate blue:r/20c positioned ~1 ~1001 ~-1 summon end_crystal run damage @s 1
execute if score #.temp blue.misc matches 4 unless predicate blue:r/20c positioned ~-1 ~1001 ~-1 summon end_crystal run damage @s 1
tp @s ~ ~ ~
execute if score #.gamemode_temp blue.misc matches 1 run gamemode survival
execute if score #.gamemode_temp blue.misc matches 2 run gamemode adventure