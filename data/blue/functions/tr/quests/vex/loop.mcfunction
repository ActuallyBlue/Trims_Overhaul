execute as @e[tag=blue.tr.quest.vex_quest,type=vindicator] at @s run function blue:tr/quests/vex/entity
kill @e[tag=blue.tr.quest.vex_passenger,predicate=!blue:shared/has_vehicle,type=marker]