execute on origin if score @s blue.tr.current_trim matches 15 run scoreboard players set #.temp blue.misc -2299
execute unless score #.temp blue.misc matches -2299 run tag @s add blue.tr.checked
execute unless score #.temp blue.misc matches -2299 run return 0
execute on origin run scoreboard players operation #.link blue.id = @s blue.id
scoreboard players operation @s blue.id = #.link blue.id
scoreboard players reset #.temp blue.misc
tag @s add blue.tr.wayfinder.grapple