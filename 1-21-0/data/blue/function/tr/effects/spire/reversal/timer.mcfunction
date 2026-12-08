scoreboard players add @s blue.tr.secondary_data 10
execute unless score @s blue.tr.primary_data matches 25.. unless entity @s[x_rotation=-90..-75] store success score @s blue.tr.secondary_data run scoreboard players set @s blue.tr.primary_data 0
execute if score @s blue.tr.primary_data matches 10..69 run particle enchant ~ ~1 ~ 0.1 0.1 0.1 3 2
scoreboard players set #.temp0 blue.misc -7412
execute if predicate blue:shared/is_sneaking run function blue:tr/effects/spire/reversal/release
scoreboard players reset #.temp0 blue.misc
execute if score @s blue.tr.secondary_data matches ..340 run return fail
execute if score @s blue.tr.primary_data matches 25.. run title @s actionbar {"translate":"blue.tr.reversal_fail","fallback":"Reversal was held for too long","italic":true,"color":"gray"}
execute if score @s blue.tr.primary_data matches 25.. run playsound block.beacon.deactivate player @a[distance=..40] ~ ~ ~ 2 1.5
scoreboard players set @s blue.tr.primary_data -50
scoreboard players reset @s blue.tr.secondary_data
scoreboard players reset @s blue.tr.fourth_data