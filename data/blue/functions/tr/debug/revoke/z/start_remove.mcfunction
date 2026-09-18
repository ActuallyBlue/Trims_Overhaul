data modify storage blue:trims temp.list_iterate set from storage blue:trims temp.list
execute store result score #.temp blue.misc run data get storage blue:trims temp.list
data modify storage blue:trims temp.list set value []
execute if score #.temp blue.misc matches 1.. run function blue:tr/debug/revoke/z/iterate
execute unless data storage blue:trims temp.list[0] run data modify storage blue:trims temp.list set value [{"translate":"gui.none","color":"dark_gray"}]