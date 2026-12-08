execute at @s[distance=..1] run return run function blue:tr/effects/bolt/placement/destroy
execute positioned ^ ^ ^-5 at @s[distance=..5] run return run function blue:tr/effects/bolt/placement/destroy
particle electric_spark
execute positioned ~-0.5 ~-0.5 ~-0.5 as @e[dx=0,type=!#blue:shared/peaceful,tag=!blue.tr.hit,predicate=!blue:shared/gamemode] positioned ~0.25 ~0.25 ~0.25 at @s[dx=0] run function blue:tr/effects/bolt/conduct/hit
execute unless block ~ ~ ~ #blue:shared/passable unless block ~ ~ ~ #blue:shared/copper_blocks run scoreboard players add #.cast blue.misc 4
scoreboard players add #.cast blue.misc 1
execute if score #.cast blue.misc matches 80.. at @s run return run function blue:tr/effects/bolt/placement/destroy
execute store result score #.temp blue.misc run random value 1..4
execute if score #.temp blue.misc matches 1 rotated ~-50 ~ positioned ^ ^ ^0.3 rotated ~50 ~ run return run function blue:tr/effects/bolt/conduct/throw-step
execute if score #.temp blue.misc matches 2 rotated ~50 ~ positioned ^ ^ ^0.3 rotated ~-50 ~ run return run function blue:tr/effects/bolt/conduct/throw-step
execute if score #.temp blue.misc matches 3 rotated ~ ~-50 positioned ^ ^ ^0.3 rotated ~ ~50 run return run function blue:tr/effects/bolt/conduct/throw-step
execute rotated ~ ~50 positioned ^ ^ ^0.3 rotated ~ ~-50 run function blue:tr/effects/bolt/conduct/throw-step