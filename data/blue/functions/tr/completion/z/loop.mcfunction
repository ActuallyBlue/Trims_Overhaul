scoreboard players set #.objective_temp blue.misc 2
execute as @e[tag=blue.tr.completion.root] at @s run function blue:tr/completion/z/entity
execute store success score #.2 blue.misc unless score #.2 blue.misc matches 1
scoreboard players reset #.objective_temp blue.misc