summon item_display ~ ~ ~ {Tags:["blue.tr.gamble.axe","smithed.entity","smithed.strict"],interpolation_duration:20,item:{id:golden_axe,Count:1b},transformation:{left_rotation:[-0.27f,0.65f,0.27f,-0.65f],right_rotation:[0f,0f,0f,1f],scale:[0.75f,0.75f,0.75f],translation:[0f,0.5f,0f]}}
scoreboard players operation #.link blue.id = @s blue.id
execute as @e[tag=blue.tr.gamble.axe,type=item_display,distance=..3] unless score @s blue.id matches 1.. run scoreboard players operation @s blue.id = #.link blue.id
execute facing entity @s eyes rotated ~ 0 run tp @e[tag=blue.tr.gamble.axe,type=item_display,distance=..0.1,limit=1] ~ ~ ~ facing ^ ^ ^-1
title @s actionbar {"translate":"blue.tr.gamble.greataxe","fallback":"Greataxe","color":"dark_green"}
playsound block.anvil.destroy player @a[distance=..40] ~ ~ ~ 2 0.5
schedule function blue:tr/effects/snout/gamble/axe/loop 1t