advancement revoke @s only blue:tr/ability/long_thorns req
tag @s add blue.tr.current_tick
execute if predicate {"condition":"location_check","predicate":{"structures":"monument"}} on attacker run damage @s[distance=6..128] 6 thorns by @a[tag=blue.tr.current_tick,distance=..1,limit=1]
execute unless predicate {"condition":"location_check","predicate":{"structures":"monument"}} on attacker run damage @s[distance=8..128] 3 thorns by @a[tag=blue.tr.current_tick,distance=..1,limit=1]
tag @s remove blue.tr.current_tick