advancement revoke @s only blue:tr/quests/vex_kill req
scoreboard players operation #.link blue.id = @e[tag=blue.tr.quest.vex_passenger,predicate=!blue:shared/has_vehicle,sort=nearest,limit=1,type=marker] blue.id
execute unless score @s blue.id = #.link blue.id run return 0
function blue:tr/quests/vex/check_lock
kill @e[tag=blue.tr.quest.vex_passenger,predicate=blue:shared/id_link,type=marker]