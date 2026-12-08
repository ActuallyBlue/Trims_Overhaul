execute unless data storage blue:trims temp.list_iterate run data modify storage blue:trims temp.list_iterate set from storage blue:trims temp.list
execute store success score #.temp blue.misc run data modify storage blue:trims temp.list_iterate[0].text set from storage blue:shared player_name
data remove storage blue:trims temp.list_iterate[0]
execute if data storage blue:trims temp.list_iterate[] if score #.temp blue.misc matches 1 run return run function blue:tr/completion/z/list_iterate
data remove storage blue:trims temp.list_iterate
execute if score #.temp blue.misc matches 0 run return 1