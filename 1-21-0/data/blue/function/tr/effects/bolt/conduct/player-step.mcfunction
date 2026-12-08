execute at @s[distance=..1] run return run function blue:tr/effects/bolt/conduct/returned
execute positioned ^ ^ ^-3 positioned ~-1.5 ~-1.5 ~-1.5 at @s[dx=2,dy=2,dz=2] run return run function blue:tr/effects/bolt/conduct/returned
particle electric_spark ~ ~0.5 ~
execute positioned ~-0.5 ~-0.5 ~-0.5 as @e[dx=0,type=!#blue:shared/peaceful,tag=!blue.tr.hit,predicate=!blue:shared/gamemode] positioned ~0.25 ~0.25 ~0.25 at @s[dx=0] run function blue:tr/effects/bolt/conduct/hit
execute unless block ~ ~ ~ #blue:shared/passable unless block ~ ~ ~ #blue:shared/copper_blocks run scoreboard players add #.cast blue.misc 4
scoreboard players add #.cast blue.misc 1
execute if score #.cast blue.misc matches 140.. at @s run return run function blue:tr/effects/bolt/conduct/returned
execute store result score #.temp blue.misc run random value 1..4
execute if score #.temp blue.misc matches 1 rotated ~-50 ~ positioned ^ ^ ^0.3 rotated ~50 ~ run return run function blue:tr/effects/bolt/conduct/player-step
execute if score #.temp blue.misc matches 2 rotated ~50 ~ positioned ^ ^ ^0.3 rotated ~-50 ~ run return run function blue:tr/effects/bolt/conduct/player-step
execute if score #.temp blue.misc matches 3 rotated ~ ~-50 positioned ^ ^ ^0.3 rotated ~ ~50 run return run function blue:tr/effects/bolt/conduct/player-step
execute rotated ~ ~50 positioned ^ ^ ^0.3 rotated ~ ~-50 run function blue:tr/effects/bolt/conduct/player-step