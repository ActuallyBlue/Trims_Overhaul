particle smoke ^ ^ ^0.5 0.8 0.8 0.8 0.01 1
execute if score #.temp blue.misc matches 1201.. run particle smoke ^ ^ ^1 0.8 0.8 0.8 0.01 1
tag @s add blue.tr.ward.ticking
execute if score #.temp blue.misc matches ..800 run tp @s ^ ^ ^0.4
execute if score #.temp blue.misc matches 801..1200 run tp @s ^ ^ ^0.6
execute if score #.temp blue.misc matches 1201..1600 run tp @s ^ ^ ^0.8
execute if score #.temp blue.misc matches 1601..2000 run tp @s ^ ^ ^1
execute if score #.temp blue.misc matches 2001.. run tp @s ^ ^ ^1.2
scoreboard players add @s blue.misc 1
execute if entity @s[x_rotation=-90..-75] if score @s blue.misc matches ..2 run return fail
execute positioned ^ ^ ^1 positioned ~-1.5 ~-2 ~-1.5 as @e[type=#blue:tr/barrier_deflectable,tag=!blue.tr.ward.deflected,tag=!smithed.strict,dx=2,dy=3,dz=2] positioned as @s run function blue:tr/effects/ward/kinetic/barrier/shootfacing
execute positioned ^ ^ ^1 positioned ~-1.5 ~-2 ~-1.5 as @e[type=!#blue:shared/no_ai,tag=!smithed.strict,type=!player,dx=2,dy=3,dz=2] positioned as @s run function blue:tr/effects/ward/kinetic/barrier/shootfacing
execute positioned ^ ^ ^1 positioned ~-1.5 ~-2 ~-1.5 as @a[predicate=!blue:shared/id_link,gamemode=!spectator,gamemode=!creative,dx=2,dy=3,dz=2] positioned as @s run function blue:tr/effects/ward/kinetic/barrier/hit
execute unless score @s blue.misc matches 15.. run return fail
execute on passengers run kill
kill