effect give @s health_boost infinite 10 true
summon marker ~ ~ ~ {Tags:["blue.tr.quest.vex_passenger"]}
scoreboard players operation @e[tag=blue.tr.quest.vex_passenger,predicate=!blue:shared/has_vehicle,distance=..1,limit=1,type=marker] blue.id = #.link blue.id
ride @e[tag=blue.tr.quest.vex_passenger,predicate=!blue:shared/has_vehicle,distance=..1,limit=1,type=marker] mount @s
damage @s 0 blue:tr/sacrifice by @a[predicate=blue:shared/id_link,distance=..32,limit=1]
tag @s remove blue.tr.temp
summon vex ~1 ~ ~ {Attributes:[{Name:"generic.knockback_resistance",Base:0.5},{Name:"generic.follow_range",Base:64}],HandItems:[{id:iron_sword,Count:1b}],Tags:["blue.tr.vex_helper"],DeathTime:-40s}
summon vex ~ ~1 ~ {Attributes:[{Name:"generic.knockback_resistance",Base:0.5},{Name:"generic.follow_range",Base:64}],HandItems:[{id:iron_sword,Count:1b}],Tags:["blue.tr.vex_helper"],DeathTime:-40s}
summon vex ~-1 ~ ~ {Attributes:[{Name:"generic.knockback_resistance",Base:0.5},{Name:"generic.follow_range",Base:64}],HandItems:[{id:iron_sword,Count:1b}],Tags:["blue.tr.vex_helper"],DeathTime:-40s}