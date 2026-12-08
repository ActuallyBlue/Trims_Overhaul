particle block gold_block ~ ~1 ~ 0.4 0.5 0.4 0 5
execute store result score #.temp0 blue.misc run loot spawn 0 0 0 loot blue:tr/z/rng_17
execute if score #.temp0 blue.misc matches 1..2 run data modify entity @s text set value '{"text":"1","color":"#F2B01A","bold":true}'
execute if score #.temp0 blue.misc matches 3..4 run data modify entity @s text set value '{"text":"2","color":"#F2B01A","bold":true}'
execute if score #.temp0 blue.misc matches 5..6 run data modify entity @s text set value '{"text":"3","color":"#F2B01A","bold":true}'
execute if score #.temp0 blue.misc matches 7..8 run data modify entity @s text set value '{"text":"4","color":"#F2B01A","bold":true}'
execute if score #.temp0 blue.misc matches 9..10 run data modify entity @s text set value '{"text":"5","color":"#F2B01A","bold":true}'
execute if score #.temp0 blue.misc matches 11..12 run data modify entity @s text set value '{"text":"6","color":"#F2B01A","bold":true}'
execute if score #.temp0 blue.misc matches 13 run data modify entity @s text set value '{"text":"7","color":"#F2B01A","bold":true}'
execute if score #.temp0 blue.misc matches 14..15 run data modify entity @s text set value '{"text":"8","color":"#F2B01A","bold":true}'
execute if score #.temp0 blue.misc matches 16..17 run data modify entity @s text set value '{"text":"9","color":"#F2B01A","bold":true}'