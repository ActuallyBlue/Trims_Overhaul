tp @s ~ ~ ~
execute if score #.temp blue.misc matches 4 run return run function blue:tr/completion/z/silence/pulse
execute if score #.temp blue.misc matches 6 run return run particle nautilus ~ ~2 ~ 0.1 0.3 0.1 5 140 force
execute if score #.temp blue.misc matches 22 run return run function blue:tr/completion/z/silence/pulse
execute unless score #.temp blue.misc matches 44.. run return fail
execute as @a[predicate=blue:shared/id_link,limit=1] run function blue:tr/completion/silence
tag @s add blue.tr.current_tick
execute positioned ~ ~1 ~ summon minecart run function blue:tr/effects/silence/vortex/entity
tag @s remove blue.tr.current_tick
kill