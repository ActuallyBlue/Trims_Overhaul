scoreboard players operation #.temp blue.misc = @s blue.tr.secondary_data
execute unless score #.temp blue.misc matches 2.. run scoreboard players add @s blue.tr.secondary_data 1
execute unless score #.temp blue.misc matches 2.. run return 0
scoreboard players reset @s blue.tr.secondary_data
scoreboard players operation #.link blue.id = @s blue.id
execute store success score #.temp blue.misc run damage @e[tag=blue.tr.host.guardian,predicate=blue:shared/id_link,type=iron_golem,distance=..200,limit=1] 20 blue:tr/sacrifice
execute if score #.temp blue.misc matches 1 positioned as @e[tag=blue.tr.host.guardian,predicate=blue:shared/id_link,type=iron_golem,distance=..200,limit=1] run particle damage_indicator ~ ~1 ~ 0.6 1 0.6 0.1 5
execute if score #.temp blue.misc matches 0 run particle damage_indicator ~ ~0.5 ~ 0.4 0.4 0.4 0.4 2
execute if score #.temp blue.misc matches 0 run damage @s 2 blue:tr/sacrifice