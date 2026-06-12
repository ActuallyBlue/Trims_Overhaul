execute if score #.20 blue.misc matches 6 as @a[scores={blue.tr.fear=1..},gamemode=!spectator] run function blue:tr/effects/eye/fear/player
execute as @a[scores={blue.tr.used_pearl=1..}] run function blue:tr/effects/eye/disfigure/curse
execute store success score #.eye.two_tick blue.misc unless score #.eye.two_tick blue.misc matches 1
execute unless score #.eye.disfigure_time blue.misc matches 1.. unless score #.20 blue.misc matches 2..10 unless score #.20 blue.misc matches 12.. as @a[scores={blue.tr.current_trim=3},tag=!blue.trim_disabled,gamemode=!spectator] at @s anchored eyes positioned ^ ^ ^2.5 run function blue:tr/effects/eye/disfigure/player
execute unless score #.eye.disfigure_time blue.misc matches 1.. run return 0
scoreboard players remove #.eye.disfigure_time blue.misc 1
scoreboard players remove @e[scores={blue.misc=1..},type=ender_pearl] blue.misc 1
scoreboard players remove @e[scores={blue.misc=1..},type=eye_of_ender] blue.misc 1
tag @e[tag=blue.tr.eye.tick] remove blue.tr.eye.tick
execute as @a[scores={blue.tr.current_trim=3},tag=!blue.trim_disabled,gamemode=!spectator] at @s anchored eyes positioned ^ ^ ^2.5 run function blue:tr/effects/eye/disfigure/player