scoreboard objectives add blue.temp dummy
data modify storage blue:trims temp.debug set from storage blue:trims stored_items
kill b163102f-0-c-0-1
summon armor_stand ~ ~ ~ {UUID:[I;-1318907857,12,0,1],Marker:1b}
tellraw @s ""
function blue:tr/debug/z/translate_stored
kill b163102f-0-c-0-1
data remove storage blue:trims temp.debug
tag @s add blue.temp
execute as @a store result score @s blue.temp run clear @s #blue:tr/templates 0
execute as @a[scores={blue.temp=1..}] run tellraw @a[tag=blue.temp,limit=1] {"translate":"blue.tr.inventory_templates","fallback":" %s has %s templates in their inventory","color":"gray","with":[{"selector":"@s"},{"score":{"name":"@s","objective":"blue.temp"}}]}
execute as @a store result score @s blue.temp if items entity @s enderchest.* #blue:tr/templates
execute as @a[scores={blue.temp=1..}] run tellraw @a[tag=blue.temp,limit=1] {"translate":"blue.tr.enderchest_templates","fallback":" %s has %s templates in their enderchest","color":"gray","with":[{"selector":"@s"},{"score":{"name":"@s","objective":"blue.temp"}}]}
tag @s remove blue.temp
scoreboard objectives remove blue.temp