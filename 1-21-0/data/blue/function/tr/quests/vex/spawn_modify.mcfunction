effect give @s health_boost infinite 10 true
summon marker ~ ~ ~ {Tags:["blue.tr.quest.vex_passenger"]}
scoreboard players operation @e[tag=blue.tr.quest.vex_passenger,predicate=!blue:shared/has_vehicle,distance=..1,limit=1,type=marker] blue.id = #.link blue.id
ride @e[tag=blue.tr.quest.vex_passenger,predicate=!blue:shared/has_vehicle,distance=..1,limit=1,type=marker] mount @s
damage @s 0 blue:tr/sacrifice by @a[predicate=blue:shared/id_link,distance=..32,limit=1]
tag @s remove blue.tr.temp
summon vex ~1 ~ ~ {attributes:[{id:"follow_range",base:64},{id:"generic.follow_range",base:64}],HandItems:[{id:iron_sword}],equipment:{mainhand:{id:iron_sword}},Tags:["blue.tr.vex_helper"],DeathTime:-40s}
summon vex ~ ~1 ~ {attributes:[{id:"follow_range",base:64},{id:"generic.follow_range",base:64}],HandItems:[{id:iron_sword}],equipment:{mainhand:{id:iron_sword}},Tags:["blue.tr.vex_helper"],DeathTime:-40s}
summon vex ~-1 ~ ~ {attributes:[{id:"follow_range",base:64},{id:"generic.follow_range",base:64}],HandItems:[{id:iron_sword}],equipment:{mainhand:{id:iron_sword}},Tags:["blue.tr.vex_helper"],DeathTime:-40s}