advancement revoke @s only blue:tr/ability/long_thorns req
tag @s add blue.tr.current_tick
execute if predicate blue:shared/in_monument on attacker run damage @s[distance=6..128] 9 thorns by @a[tag=blue.tr.current_tick,distance=..1,limit=1]
execute unless predicate blue:shared/in_monument on attacker run damage @s[distance=8..128] 3 thorns by @a[tag=blue.tr.current_tick,distance=..1,limit=1]
tag @s remove blue.tr.current_tick