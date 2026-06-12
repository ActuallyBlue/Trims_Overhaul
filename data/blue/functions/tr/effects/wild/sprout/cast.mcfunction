scoreboard players add #.temp blue.misc 1
execute unless block ~ ~ ~ #blue:trims/sproutable[age=0] if score #.temp blue.misc matches 1..60 positioned ^ ^ ^-0.1 run function blue:tr/effects/wild/sprout/cast
execute unless block ~ ~ ~ #blue:trims/sproutable[age=0] run return 0
execute if entity @s[advancements={blue:tr/ability/sprout={wheat=true}}] run scoreboard players set #.temp blue.misc -1
execute if entity @s[advancements={blue:tr/ability/sprout={potato=true}}] run scoreboard players set #.temp blue.misc -2
execute if entity @s[advancements={blue:tr/ability/sprout={carrot=true}}] run scoreboard players set #.temp blue.misc -3
execute if entity @s[advancements={blue:tr/ability/sprout={beetroot=true}}] run scoreboard players set #.temp blue.misc -4
execute if entity @s[advancements={blue:tr/ability/sprout={torchflower=true}}] run scoreboard players set #.temp blue.misc -5
execute if entity @s[advancements={blue:tr/ability/sprout={pitcher=true}}] run scoreboard players set #.temp blue.misc -6
item modify entity @s[gamemode=!creative] weapon blue:shared/reduce_count
execute positioned ~ ~ ~-1 if block ~ ~-1 ~ farmland if block ~ ~ ~ air run function blue:tr/effects/wild/sprout/place
execute unless score #.temp blue.misc matches 0 positioned ~1 ~ ~ if block ~ ~-1 ~ farmland if block ~ ~ ~ air run function blue:tr/effects/wild/sprout/place
execute unless score #.temp blue.misc matches 0 positioned ~ ~ ~1 if block ~ ~-1 ~ farmland if block ~ ~ ~ air run function blue:tr/effects/wild/sprout/place
execute unless score #.temp blue.misc matches 0 positioned ~-1 ~ ~ if block ~ ~-1 ~ farmland if block ~ ~ ~ air run function blue:tr/effects/wild/sprout/place
execute unless score #.temp blue.misc matches 0 positioned ~1 ~ ~-1 if block ~ ~-1 ~ farmland if block ~ ~ ~ air run function blue:tr/effects/wild/sprout/place
execute unless score #.temp blue.misc matches 0 positioned ~-1 ~ ~-1 if block ~ ~-1 ~ farmland if block ~ ~ ~ air run function blue:tr/effects/wild/sprout/place
execute unless score #.temp blue.misc matches 0 positioned ~-1 ~ ~1 if block ~ ~-1 ~ farmland if block ~ ~ ~ air run function blue:tr/effects/wild/sprout/place
execute unless score #.temp blue.misc matches 0 positioned ~1 ~ ~1 if block ~ ~-1 ~ farmland if block ~ ~ ~ air run function blue:tr/effects/wild/sprout/place