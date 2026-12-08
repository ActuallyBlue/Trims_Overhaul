execute if entity @s[advancements={blue:tr/tags={sacrifice_hit=true}}] as @a[tag=blue.tr.current_tick,distance=..32,limit=1] positioned as @s run function blue:tr/effects/host/sacrifice
advancement revoke @s only blue:tr/tags sacrifice_hit
execute unless score #.20 blue.misc matches 9 run return fail
effect give @a[tag=blue.tr.current_tick,distance=..32,limit=1] resistance 2 1 true
effect give @s resistance 2 1 true