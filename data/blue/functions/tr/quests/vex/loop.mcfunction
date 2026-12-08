execute as @e[tag=blue.tr.quest.vex_quest,type=vindicator] at @s run function blue:tr/quests/vex/entity
execute if entity @e[tag=blue.tr.quest.vex_passenger,type=marker,limit=1] run schedule function blue:tr/quests/vex/loop 1t
kill @e[tag=blue.tr.quest.vex_passenger,predicate=!blue:shared/has_vehicle,type=marker]