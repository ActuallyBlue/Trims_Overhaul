execute store result score #.temp blue.misc run random value 0..17
execute if score #.temp blue.misc matches 15.. store result score #.temp blue.misc run random value 1..17
execute if score #.temp blue.misc matches 0 run data modify storage blue:trims display append value {"text":"☐","color":"gray"}
execute if score #.temp blue.misc matches 0 if score @s blue.tr.trophy_data matches 4.. run scoreboard players set #.temp blue.misc 3
execute if score #.temp blue.misc matches 1..7 run data modify storage blue:trims display append value {"text":"⚁","color":"dark_green"}
execute if score #.temp blue.misc matches 8..14 run data modify storage blue:trims display append value {"text":"⚃","color":"dark_green"}
execute if score #.temp blue.misc matches 15.. run data modify storage blue:trims display append value {"text":"⚅","color":"dark_green"}
data modify storage blue:trims display append value {"text":"  "}
execute positioned ~ ~1 ~ run function blue:tr/effects/snout/gamble/item/good