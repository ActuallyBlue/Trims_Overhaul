advancement revoke @s only blue:tr/tags not_sneaking
scoreboard players operation #.link blue.id = @s blue.id
execute if entity @s[scores={blue.tr.third_data=1..,blue.tr.secondary_cooldown=1..}] unless score @s blue.tr.primary_cooldown matches 1.. run function blue:tr/effects/display_secondary_cooldown
execute if entity @s[scores={blue.tr.third_data=1..,blue.tr.primary_cooldown=1..}] run function blue:tr/effects/display_primary_cooldown
execute unless score @s blue.tr.third_data matches 1.. if items entity @s weapon trident run title @s actionbar {"text":"🌊🌊🌊🌊🌊🌊🌊🌊🌊","italic":true,"color":"dark_aqua"}
execute as @e[tag=blue.tr.tide.owned,predicate=blue:shared/id_link,sort=nearest,type=trident] at @s run function blue:tr/effects/tide/loyalty/stop
execute if score #.temp blue.misc matches 1 unless score @s blue.tr.primary_cooldown matches 1.. if score @s blue.tr.third_data matches 1.. run function blue:tr/effects/tide/aquatic/burst/checks