execute unless data storage blue:trims temp.list[{translate:"gui.none"}] run function blue:tr/completion/z/list_iterate
execute unless data storage blue:trims temp.list[{translate:"gui.none"}] if score #.temp blue.misc matches 0 run return 0
data remove storage blue:trims temp.list[{translate:"gui.none"}]
data modify storage blue:trims temp.list append value {"text":"","id":0}
data modify storage blue:trims temp.list[-1].text set from storage blue:shared player_name
execute store result storage blue:trims temp.list[-1].id int 1 run scoreboard players get @s blue.id