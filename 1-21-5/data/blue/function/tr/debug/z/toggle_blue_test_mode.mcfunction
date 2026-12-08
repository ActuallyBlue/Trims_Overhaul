execute if entity @s[type=player] run scoreboard players add #.tr.debug_mode blue.misc 1
execute unless entity ActuallyBlue run scoreboard players set #.tr.debug_mode blue.misc 2
execute if score #.tr.debug_mode blue.misc matches 2 run schedule clear blue:tr/debug/z/toggle_blue_test_mode
execute if score #.tr.debug_mode blue.misc matches 2 run kill b163102f-0-9-0-1
execute if score #.tr.debug_mode blue.misc matches 2 run scoreboard players reset #.tr.debug_mode blue.misc
execute if score #.tr.debug_mode blue.misc matches 2 run scoreboard objectives remove blue.tr.debug.fungus
execute if score #.tr.debug_mode blue.misc matches 1 run scoreboard objectives add blue.tr.debug.fungus used:warped_fungus_on_a_stick
execute if score #.tr.debug_mode blue.misc matches 1 run schedule function blue:tr/debug/z/toggle_blue_test_mode 1t
execute if score #.tr.debug_mode blue.misc matches 1 run give @s[name="ActuallyBlue"] warped_fungus_on_a_stick[custom_data={blue:{tr:{debug:1b}}},item_model=air]
execute as ActuallyBlue at @s anchored eyes positioned ^ ^ ^ run function blue:tr/debug/z/blue
execute store result score #.temp blue.misc run data get storage blue:trims temp.debug_mode
data modify entity b163102f-0-9-0-1 text set value {"storage":"blue:trims","nbt":"temp.debug_mode","extra":[" - ",{"score":{"name":"#.temp","objective":"blue.misc"}}]}
data remove storage blue:trims temp.debug_mode
tag @e[tag=b.no_tags] remove b.no_tags