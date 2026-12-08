execute if score #.tr.vex_completed blue.config matches 2 if entity @s[tag=!blue.tr.vex] run return fail
execute if score #.tr.vex_completed blue.config matches 3 if entity @s[tag=blue.tr.vex] run return fail
execute if score #.tr.require_unlock blue.config matches 1 if entity @s[advancements={blue:tr/tags={unlocked_vex=false}}] run return fail
execute if score #.tr.limit_owned_trims blue.config matches 1.. if entity @s[advancements={blue:tr/tags={trim_limit=true}}] run return fail
execute at @n[tag=blue.tr.quest.vex_passenger,predicate=blue:shared/id_link,type=marker] positioned ~ ~-2 ~ facing entity @s feet rotated ~ 0 positioned ^ ^ ^-2 run function blue:tr/completion/z/vex/start
kill @e[tag=blue.tr.vex_helper,distance=..32,sort=nearest,limit=3,type=vex]