advancement revoke @s only blue:tr/quests/dune req
execute if score #.tr.dune_completed blue.config matches 2 if entity @s[tag=!blue.tr.dune] run return fail
execute if score #.tr.dune_completed blue.config matches 3 if entity @s[tag=blue.tr.dune] run return fail
execute if score #.tr.require_unlock blue.config matches 1 if entity @s[advancements={blue:tr/tags={unlocked_dune=false}}] run return fail
execute if score #.tr.limit_owned_trims blue.config matches 1.. if entity @s[advancements={blue:tr/tags={trim_limit=true}}] run return fail
execute if entity @s[advancements={blue:tr/blacklist={dune=true}}] run return fail
schedule function blue:tr/quests/dune_loop 10t
execute positioned as @e[distance=..16,type=falling_block,nbt={BlockState:{Name:"minecraft:suspicious_sand"}}] if entity @e[distance=0.1..,dy=9,type=falling_block,nbt={BlockState:{Name:"minecraft:suspicious_sand"}}] positioned ~-1.5 ~-7 ~-1.5 run tag @e[type=!#blue:shared/peaceful,dx=2,dy=8,dz=2] add blue.tr.quest.dune
execute store result score #.temp blue.misc run tag @e[tag=blue.tr.quest.dune,distance=..25] remove blue.tr.quest.dune
execute if score #.temp blue.misc >= #.tr.dune_quest blue.config run function blue:tr/completion/z/dune/start