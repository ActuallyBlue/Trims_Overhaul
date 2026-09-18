execute store result score #.temp0 blue.misc run data get storage blue:trims temp.list_iterate[0].id
execute unless score #.temp0 blue.misc = @s blue.id run data modify storage blue:trims temp.list append from storage blue:trims temp.list_iterate[0]
data remove storage blue:trims temp.list_iterate[0]
scoreboard players remove #.temp blue.misc 1
execute if score #.temp blue.misc matches 1.. run function blue:tr/debug/revoke/z/iterate