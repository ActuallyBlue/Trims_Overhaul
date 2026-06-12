scoreboard players reset #.temp blue.misc
execute on origin at @s run function blue:tr/inv/item/shortcut_player
execute unless score #.temp blue.misc matches -9912 run function blue:tr/inv/item/quick_return