scoreboard players operation #.link blue.id = @a[tag=blue.tr.current_tick,distance=..24,limit=1] blue.id
execute store success score #.temp0 blue.misc if entity @e[tag=blue.tr.host.guardian,predicate=blue:shared/id_link,distance=..32,type=iron_golem,limit=1]
execute if score #.temp0 blue.misc matches 0 positioned as @a[tag=blue.tr.current_tick,distance=..24,limit=1] run particle damage_indicator ~ ~0.5 ~ 0.4 0.4 0.4 0.4 4
execute if score #.temp0 blue.misc matches 0 if score @a[tag=blue.tr.current_tick,distance=..24,limit=1] blue.health matches 10.. run effect give @s instant_health 1 0 true
execute if score #.temp0 blue.misc matches 0 run damage @a[tag=blue.tr.current_tick,distance=..24,scores={blue.health=10..},limit=1] 4 blue:tr/sacrifice
execute if score #.temp0 blue.misc matches 1 run effect give @s instant_health 1 0 true
execute if score #.temp0 blue.misc matches 1 positioned as @e[tag=blue.tr.host.guardian,predicate=blue:shared/id_link,distance=..32,type=iron_golem,limit=1] run particle damage_indicator ~ ~1 ~ 0.6 1 0.6 0.1 10
execute if score #.temp0 blue.misc matches 1 run damage @e[tag=blue.tr.host.guardian,predicate=blue:shared/id_link,distance=..32,type=iron_golem,limit=1] 40 blue:tr/sacrifice
execute if score #.temp0 blue.misc matches 1 as @a[tag=blue.tr.current_tick,advancements={blue:tr/tags={host_trophy=false}}] at @s run function blue:tr/effects/give_trophy