advancement revoke @s only blue:tr/quests/vex_hit req
scoreboard players operation #.link blue.id = @s blue.id
scoreboard players set #.temp blue.misc 0
execute on attacker if entity @s[tag=blue.tr.vex.isolated] run scoreboard players set #.temp blue.misc 1
execute if score #.temp blue.misc matches 1 facing entity @e[tag=blue.tr.quest.vex_passenger,predicate=blue:shared/id_link,distance=..9,limit=1,type=marker] eyes rotated ~ 0 run summon evoker_fangs ^ ^-0.25 ^-3 {Warmup:8,Tags:["blue.tr.quest.vex_fang"]}
execute facing entity @e[tag=blue.tr.quest.vex_passenger,predicate=blue:shared/id_link,distance=..9,limit=1,type=marker] eyes rotated ~ 0 run summon evoker_fangs ^ ^-0.25 ^-1 {Warmup:4,Tags:["blue.tr.quest.vex_fang"]}
execute as @e[tag=blue.tr.quest.vex_passenger,predicate=blue:shared/id_link,distance=..9,limit=1,type=marker] on vehicle run data modify storage blue:shared UUID set from entity @s UUID
execute as @e[tag=blue.tr.quest.vex_fang,distance=..10,limit=2,type=evoker_fangs] run data modify entity @s Owner set from storage blue:shared UUID
execute as @e[tag=blue.tr.quest.vex_fang,distance=..10,type=evoker_fangs,limit=2] at @s facing entity @e[tag=blue.tr.quest.vex_passenger,predicate=blue:shared/id_link,distance=..9,limit=1,type=marker] eyes rotated ~90 0 run tp @s ~ ~ ~ ~ ~