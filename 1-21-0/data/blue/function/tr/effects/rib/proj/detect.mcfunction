execute if score #.rib.strict_projectile blue.config matches 1 if score @s blue.tr.combat matches 200.. run return fail
scoreboard players operation #.link blue.id = @s blue.id
tag @s add blue.tr.sneaking
execute positioned ^ ^ ^0.6 store success score #.temp blue.misc run tp @e[tag=blue.tr.rib.hitbox,predicate=blue:shared/id_link,limit=1,type=interaction] ~ ~-0.2 ~
execute unless score #.temp blue.misc matches 1 positioned ^ ^ ^0.6 positioned ~ ~-0.2 ~ summon interaction run function blue:tr/effects/rib/proj/spawn_interaction
execute positioned ^ ^ ^0.6 as @e[tag=blue.tr.rib.hitbox,predicate=blue:shared/id_link,distance=..5,limit=1,type=interaction] run function blue:tr/effects/rib/proj/interaction
execute if score #.temp blue.misc matches 3 run function blue:tr/effects/rib/proj/spawn_fireball
execute if score #.temp blue.misc matches 2 run function blue:tr/effects/rib/proj/spawn_skull