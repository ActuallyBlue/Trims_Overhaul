scoreboard players reset #.cast blue.misc
scoreboard players operation #.temp1 blue.misc = @s blue.tr.primary_data
execute if score #.temp1 blue.misc matches 101..599 run scoreboard players set #.temp1 blue.misc 100
execute if score #.temp1 blue.misc matches 600.. run scoreboard players set #.temp1 blue.misc 160
execute if score @s blue.tr.primary_data matches 600..601 run function blue:tr/effects/raiser/piercer/extend
scoreboard players remove #.temp1 blue.misc 48
playsound block.candle.extinguish block @a[distance=..20] ^ ^ ^1 2 0.5
function blue:tr/effects/raiser/piercer/cast
scoreboard players add #.temp1 blue.misc 48