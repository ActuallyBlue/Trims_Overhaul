data modify entity @s Motion set from storage blue:shared Pos
execute if predicate blue:shared/in_world run data modify entity @s Time set value 200
scoreboard players set @s blue.misc 10
tag @s add blue.tr.dune.tossed