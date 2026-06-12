tag @s add blue.tr.ward.field
execute store result score @s blue.tr.schedule_context run schedule function blue:tr/effects/ward/kinetic/field/sound 30t append
scoreboard players operation @s blue.tr.damage_blocked = #.temp blue.misc
scoreboard players operation @s blue.id = #.link blue.id