playsound item.brush.brushing.sand.complete player @a[x=0] ~ ~ ~ 3 0.5
playsound item.brush.brushing.sand.complete player @a[x=0] ~ ~ ~ 3 0.5
playsound entity.lightning_bolt.impact player @a ~ ~ ~ 0.5 1.25
playsound item.elytra.flying player @a ~ ~ ~ 1.5 1.35
summon marker ~ ~ ~ {Tags:["blue.tr.dune.sandstorm"]}
scoreboard players operation #.link blue.id = @s blue.id
execute as @e[tag=blue.tr.dune.sandstorm,type=marker,distance=..1] unless score @s blue.id matches 1.. run scoreboard players operation @s blue.id = #.link blue.id
scoreboard players set #.temp blue.misc -592
schedule function blue:tr/effects/dune/sandstorm/loop 1t
effect give @s invisibility 8 0
effect give @s speed 4 2 true