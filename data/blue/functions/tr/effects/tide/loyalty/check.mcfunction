execute store result score #.temp blue.misc run data get entity @s life
execute if score #.temp blue.misc matches ..1 on origin if score @s blue.tr.current_trim matches 12 run scoreboard players set #.temp blue.misc -9412
execute unless score #.temp blue.misc matches -9412 run tag @s add blue.tr.tide.checked
execute unless score #.temp blue.misc matches -9412 run return 0
execute on origin run scoreboard players operation #.link blue.id = @s blue.id
scoreboard players operation @s blue.id = #.link blue.id
schedule function blue:tr/effects/tide/loyalty/loop 1t
tag @s add blue.tr.tide.owned