execute if items entity @s contents #fishes[count=1] on origin if entity @s[tag=blue.tr.current_tick] run scoreboard players set #.temp0 blue.misc -596
execute unless score #.temp0 blue.misc matches -596 run return fail
scoreboard players reset #.temp0 blue.misc
execute on origin run scoreboard players operation #.temp blue.misc = @s blue.tr.primary_cooldown
execute if score #.temp blue.misc matches 1.. on origin run function blue:tr/effects/display_primary_cooldown
execute if score #.temp blue.misc matches 1.. run return run function blue:tr/inv/item/quick_return
execute on origin if predicate blue:tr/pirate run scoreboard players set #.temp0 blue.misc -597
execute summon area_effect_cloud run data modify storage blue:shared Pos set from entity @s Pos
execute store result score #x blue.misc run data get storage blue:shared Pos[0] 1000
execute store result score #y blue.misc run data get storage blue:shared Pos[1] 1000
execute store result score #z blue.misc run data get storage blue:shared Pos[2] 1000
scoreboard players operation #x blue.misc += #y blue.misc
scoreboard players operation #x blue.misc += #z blue.misc
execute on origin run scoreboard players operation #z blue.misc = @s blue.tr.secondary_cooldown
execute unless score #x blue.misc = #z blue.misc on origin run scoreboard players operation @s blue.tr.secondary_cooldown = #x blue.misc
execute store success score #.temp blue.misc unless score #x blue.misc = #z blue.misc
execute on origin run scoreboard players operation #.link blue.id = @s blue.id
execute on origin run scoreboard players operation #.coast.bonus blue.misc = @s blue.tr.primary_data
scoreboard players set #.tr.entity_exists blue.misc 1
execute if items entity @s contents cod on origin at @s anchored eyes positioned ^ ^ ^0.5 summon item_display run function blue:tr/effects/coast/fire/cod
execute if items entity @s contents salmon on origin at @s anchored eyes positioned ^ ^ ^0.5 summon item_display run function blue:tr/effects/coast/fire/salmon
execute if items entity @s contents cooked_cod on origin at @s anchored eyes positioned ^ ^ ^0.5 summon item_display run function blue:tr/effects/coast/fire/cod
execute if items entity @s contents pufferfish on origin at @s anchored eyes positioned ^ ^ ^0.5 run function blue:tr/effects/coast/fire/pufferfish
execute if items entity @s contents tropical_fish on origin at @s anchored eyes positioned ^ ^ ^0.5 summon item_display run function blue:tr/effects/coast/fire/tropical
execute if items entity @s contents cooked_salmon on origin at @s anchored eyes positioned ^ ^ ^0.5 summon item_display run function blue:tr/effects/coast/fire/salmon
kill