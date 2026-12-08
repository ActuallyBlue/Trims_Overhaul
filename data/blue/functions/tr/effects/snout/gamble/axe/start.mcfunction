summon item_display ~ ~0.1 ~ {Tags:["blue.tr.gamble.axe","blue.tr.gamble.axe_temp","smithed.entity","smithed.strict"],interpolation_duration:20,item:{id:golden_axe,Count:1b},transformation:{left_rotation:[-0.27f,0.65f,0.27f,-0.65f],right_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],translation:[0f,0.5f,0f]}}
scoreboard players operation @e[tag=blue.tr.gamble.axe_temp,type=item_display,distance=..1,limit=1] blue.id = #.link blue.id
execute facing entity @s eyes rotated ~ 0 run tp @e[tag=blue.tr.gamble.axe_temp,type=item_display,distance=..1,limit=1] ~ ~ ~ facing ^ ^ ^-1
tag @e[tag=blue.tr.gamble.axe_temp,type=item_display,distance=..1,limit=1] remove blue.tr.gamble.axe_temp
title @s actionbar {"translate":"blue.tr.gamble.greataxe","fallback":"Greataxe","color":"dark_green"}
schedule function blue:tr/effects/snout/gamble/axe/loop 1t