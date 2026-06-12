particle happy_villager
scoreboard players add #.temp0 blue.misc 1
execute if score #.temp0 blue.misc matches 60.. run kill
execute unless score #.temp0 blue.misc matches 60.. positioned ~-0.5 ~-0.5 ~-0.5 as @p[dx=0,tag=!blue.tr.trusted_player] positioned ~0.25 ~0.25 ~0.25 at @s[dx=0] run function blue:tr/effects/wild/trap/stung
execute unless score #.temp0 blue.misc matches 60.. positioned ~ ~1 ~ facing entity @p[distance=..8,tag=!blue.tr.trusted_player] eyes positioned ~ ~-1 ~ positioned ^ ^0.1 ^0.1 run function blue:tr/effects/wild/trap/sting_cast