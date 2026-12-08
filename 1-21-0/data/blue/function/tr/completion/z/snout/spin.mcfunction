particle block{block_state:gold_block} ~ ~1 ~ 0.4 0.5 0.4 0 5
execute store result score #.temp0 blue.misc run random value 1..9
execute if score #.temp0 blue.misc matches 1 run return run data modify entity @s text set value '{"text":"1","color":"#F2B01A","bold":true}'
execute if score #.temp0 blue.misc matches 2 run return run data modify entity @s text set value '{"text":"2","color":"#F2B01A","bold":true}'
execute if score #.temp0 blue.misc matches 3 run return run data modify entity @s text set value '{"text":"3","color":"#F2B01A","bold":true}'
execute if score #.temp0 blue.misc matches 4 run return run data modify entity @s text set value '{"text":"4","color":"#F2B01A","bold":true}'
execute if score #.temp0 blue.misc matches 5 run return run data modify entity @s text set value '{"text":"5","color":"#F2B01A","bold":true}'
execute if score #.temp0 blue.misc matches 6 run return run data modify entity @s text set value '{"text":"6","color":"#F2B01A","bold":true}'
execute if score #.temp0 blue.misc matches 7 run return run data modify entity @s text set value '{"text":"7","color":"#F2B01A","bold":true}'
execute if score #.temp0 blue.misc matches 8 run return run data modify entity @s text set value '{"text":"8","color":"#F2B01A","bold":true}'
execute if score #.temp0 blue.misc matches 9 run data modify entity @s text set value '{"text":"9","color":"#F2B01A","bold":true}'