execute store result storage blue:trims temp.id int 1 run scoreboard players get @a[tag=blue.tr.current_tick,distance=..16,limit=1] blue.id
function blue:tr/delayed/cmd/trust/define/player
execute store success score #.temp blue.misc if entity @s[tag=blue.tr.trusted_player]
execute if score #.temp blue.misc matches 1 run tag @s remove blue.tr.trusted_player
execute if score #.temp blue.misc matches 1 run return 0
particle sculk_charge 0 ~ ~0.8 ~ 0.3 0.5 0.3 0.02 4
execute if biome ~ ~ ~ deep_dark run schedule function blue:tr/effects/silence/muffle_loop 1t
execute if biome ~ ~ ~ deep_dark run effect give @s darkness 6 78 true
execute unless biome ~ ~ ~ deep_dark run effect give @s darkness 5 1 true