advancement revoke @s only blue:tr/ability/isolate_kill
execute if entity @s[tag=!blue.tr.vex.isolated] run return 0
execute store result score @s blue.tr.schedule_context run schedule function blue:tr/effects/vex/strike/refresh 1t
function blue:tr/effects/vex/de-isolate
scoreboard players reset @s[scores={blue.tr.secondary_cooldown=..30}] blue.tr.secondary_cooldown
effect give @s invisibility 5 0 true
effect give @s strength 5 0 true
effect give @s speed 5 0 true
effect give @s strength 1 1
effect give @s speed 1 2
particle flash ~ ~0.5 ~