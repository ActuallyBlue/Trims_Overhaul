advancement revoke @s only blue:tr/ability/sprout
execute unless score @s blue.tr.current_trim matches 16 run return 0
scoreboard players reset #.temp blue.misc
execute anchored eyes positioned ^ ^0.25 ^6 run function blue:tr/effects/wild/sprout/cast