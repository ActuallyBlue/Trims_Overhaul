item replace block 200600 2 200600 container.10 from entity @s weapon
data modify storage blue:trims item.Item.id set from block 200600 2 200600 Items[{Slot:10b}].id
execute if score #.temp blue.misc matches -1 unless data storage blue:trims item.Item{id:"minecraft:wheat_seeds"} run scoreboard players set #.temp blue.misc 0
execute if score #.temp blue.misc matches -1 run item modify entity @s[gamemode=!creative] weapon blue:shared/reduce_count
execute if score #.temp blue.misc matches -1 run setblock ~ ~ ~ wheat
execute if score #.temp blue.misc matches -2 unless data storage blue:trims item.Item{id:"minecraft:potato"} run scoreboard players set #.temp blue.misc 0
execute if score #.temp blue.misc matches -2 run item modify entity @s[gamemode=!creative] weapon blue:shared/reduce_count
execute if score #.temp blue.misc matches -2 run setblock ~ ~ ~ potatoes
execute if score #.temp blue.misc matches -3 unless data storage blue:trims item.Item{id:"minecraft:carrot"} run scoreboard players set #.temp blue.misc 0
execute if score #.temp blue.misc matches -3 run item modify entity @s[gamemode=!creative] weapon blue:shared/reduce_count
execute if score #.temp blue.misc matches -3 run setblock ~ ~ ~ carrots
execute if score #.temp blue.misc matches -4 unless data storage blue:trims item.Item{id:"minecraft:beetroot_seeds"} run scoreboard players set #.temp blue.misc 0
execute if score #.temp blue.misc matches -4 run item modify entity @s[gamemode=!creative] weapon blue:shared/reduce_count
execute if score #.temp blue.misc matches -4 run setblock ~ ~ ~ beetroots
execute if score #.temp blue.misc matches -5 unless data storage blue:trims item.Item{id:"minecraft:torchflower_seeds"} run scoreboard players set #.temp blue.misc 0
execute if score #.temp blue.misc matches -5 run item modify entity @s[gamemode=!creative] weapon blue:shared/reduce_count
execute if score #.temp blue.misc matches -5 run setblock ~ ~ ~ torchflower_crop
execute if score #.temp blue.misc matches -6 unless data storage blue:trims item.Item{id:"minecraft:pitcher_pod"} run scoreboard players set #.temp blue.misc 0
execute if score #.temp blue.misc matches -6 run item modify entity @s[gamemode=!creative] weapon blue:shared/reduce_count
execute if score #.temp blue.misc matches -6 run setblock ~ ~ ~ pitcher_crop
execute unless score #.temp blue.misc matches 0 align xyz run particle composter ~0.5 ~0.1 ~0.5 0.25 0.1 0.25 0 3