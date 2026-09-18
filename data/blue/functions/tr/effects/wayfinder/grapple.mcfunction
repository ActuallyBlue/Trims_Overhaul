execute unless entity @s[tag=blue.tr.wayfinder.grapple] run function blue:tr/effects/wayfinder/unchecked
execute unless entity @s[tag=blue.tr.wayfinder.grapple] run return 0
scoreboard players operation #.link blue.id = @s blue.id
execute unless entity @a[tag=blue.tr.current_tick,predicate=blue:shared/id_link,limit=1] run return 0
particle enchant
execute if block ~ ~-0.25 ~ water run tag @s add blue.tr.checked
scoreboard players set #.temp blue.misc 1
execute if block ~ ~-0.5 ~ #blue:shared/passable if block ~0.5 ~ ~ #blue:shared/passable if block ~-0.5 ~ ~ #blue:shared/passable if block ~ ~ ~0.5 #blue:shared/passable if block ~ ~ ~-0.5 #blue:shared/passable if block ~ ~0.5 ~ #blue:shared/passable if block ~-0.5 ~ ~-0.5 #blue:shared/passable if block ~0.5 ~ ~-0.5 #blue:shared/passable if block ~-0.5 ~ ~0.5 #blue:shared/passable if block ~0.5 ~ ~0.5 #blue:shared/passable if block ~-0.5 ~0.5 ~-0.5 #blue:shared/passable if block ~-0.5 ~0.5 ~0.5 #blue:shared/passable if block ~-0.5 ~0.5 ~ #blue:shared/passable if block ~0.5 ~0.5 ~ #blue:shared/passable if block ~-0.5 ~-0.5 ~-0.5 #blue:shared/passable if block ~-0.5 ~-0.5 ~0.5 #blue:shared/passable if block ~-0.5 ~-0.5 ~ #blue:shared/passable if block ~0.5 ~-0.5 ~ #blue:shared/passable if block ~-0.5 ~0.5 ~-0.5 #blue:shared/passable if block ~0.5 ~0.5 ~-0.5 #blue:shared/passable if block ~-0.5 ~0.5 ~0.5 #blue:shared/passable if block ~0.5 ~0.5 ~0.5 #blue:shared/passable if block ~-0.5 ~-0.5 ~-0.5 #blue:shared/passable if block ~0.5 ~-0.5 ~-0.5 #blue:shared/passable if block ~-0.5 ~-0.5 ~0.5 #blue:shared/passable if block ~0.5 ~-0.5 ~0.5 #blue:shared/passable run scoreboard players set #.temp blue.misc 0
execute if score #.temp blue.misc matches 0 positioned ~-0.99 ~-0.99 ~-0.99 as @e[dx=0,type=!fishing_bobber,tag=!blue.tr.current_tick] positioned ~0.995 ~0.995 ~0.995 if entity @s run scoreboard players set #.temp blue.misc 1
execute if score #.temp blue.misc matches 0 run return 0
execute at @a[tag=blue.tr.current_tick,limit=1] positioned ~ ~-0.5 ~ facing entity @s eyes on origin run function blue:tr/effects/wayfinder/launch
playsound entity.fishing_bobber.retrieve player @a[distance=..20] ~ ~ ~ 1 0.5
playsound entity.fishing_bobber.retrieve player @a[distance=..20] ~ ~ ~ 1 0.5
particle crit ~ ~ ~ 0.1 0.1 0.1 0.2 12
kill