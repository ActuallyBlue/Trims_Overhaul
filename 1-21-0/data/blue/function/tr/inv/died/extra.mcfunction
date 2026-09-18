execute if entity @s[tag=blue.tr.root] run data modify storage blue:trims fake_inv append from entity @s Item
execute if entity @s[tag=blue.tr.root] run scoreboard players add #.drop_temp blue.misc 1
data modify entity @s {} merge from storage blue:trims merge.item_data
tp @s @a[tag=blue.tr.killer,limit=1]
tag @s add blue.tr.extra