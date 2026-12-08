execute if data entity @s {Age:5999s} run return fail
data merge entity @s {PickupDelay:0s,Health:32767s}
data modify entity @s Owner set from entity @s Thrower
execute on origin run tag @s add blue.tr.quick_return
tp @s @a[tag=blue.tr.quick_return,limit=1]
tag @a[tag=blue.tr.quick_return,limit=1] remove blue.tr.quick_return