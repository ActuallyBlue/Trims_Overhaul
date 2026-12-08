scoreboard players add @s blue.misc 1
schedule function blue:tr/effects/bolt/placement/loop 1t
execute if entity @s[tag=blue.tr.bolt.electrified] run particle electric_spark ~ ~ ~ 0.4 0.4 0.4 0.2 2 force
execute store result storage blue:trims temp.id int 1 run scoreboard players get @s blue.id
execute as @a[distance=..24] run function blue:tr/delayed/cmd/trust/define/player
execute if entity @s[tag=!blue.tr.bolt.electrified] if predicate {"condition":"all_of","type":"all_of","terms":[{"condition":"random_chance","type":"random_chance","chance":0.5},{"condition":"entity_properties","type":"entity_properties","entity":"this","predicate":{"periodic_tick":9}}]} positioned ~-1.5 ~-1.5 ~-1.5 as @a[dx=2,dy=2,dz=2,tag=!blue.tr.trusted_player] at @s run function blue:tr/effects/bolt/zap
execute if entity @s[tag=blue.tr.bolt.electrified] if predicate {"condition":"all_of","type":"all_of","terms":[{"condition":"random_chance","type":"random_chance","chance":0.5},{"condition":"entity_properties","type":"entity_properties","entity":"this","predicate":{"periodic_tick":4}}]} positioned ~-1.5 ~-1.5 ~-1.5 as @a[dx=2,dy=2,dz=2,tag=!blue.tr.trusted_player] at @s run function blue:tr/effects/bolt/zap
tag @a[tag=blue.tr.trusted_player] remove blue.tr.trusted_player
execute unless score @s[tag=!blue.tr.bolt.electrified] blue.misc matches 60.. if block ~ ~ ~ #blue:shared/copper_blocks run return fail
execute unless score @s[tag=blue.tr.bolt.electrified] blue.misc matches 120.. if block ~ ~ ~ #blue:shared/copper_blocks run return fail
scoreboard players operation #.link blue.id = @s blue.id
execute if entity @s[tag=blue.tr.bolt.electrified] run function blue:tr/effects/bolt/placement/electric_expire
execute as @a[scores={blue.tr.current_trim=17},predicate=blue:shared/id_link,limit=1] positioned ~ ~-0.5 ~ facing entity @s feet run function blue:tr/effects/bolt/conduct/player-start
scoreboard players reset #.electrified blue.misc
execute if block ~ ~ ~ #blue:shared/copper_blocks run fill ~ ~ ~ ~ ~ ~ air destroy
particle wax_on ~ ~ ~ 0.4 0.4 0.4 0.1 12
kill