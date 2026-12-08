data modify storage blue:trims inventory set from entity @s Inventory
execute if data storage blue:trims inventory[{tag:{blue:{trim:true}}}] run function blue:tr/inv/templates/update_data
scoreboard players set #.objective_temp blue.misc 2
execute if data storage blue:trims inventory[{id:"minecraft:wayfinder_armor_trim_smithing_template"}] run function blue:tr/inv/templates/wayfinder
execute if data storage blue:trims inventory[{id:"minecraft:silence_armor_trim_smithing_template"}] run function blue:tr/inv/templates/silence
execute if data storage blue:trims inventory[{id:"minecraft:shaper_armor_trim_smithing_template"}] run function blue:tr/inv/templates/shaper
execute if data storage blue:trims inventory[{id:"minecraft:raiser_armor_trim_smithing_template"}] run function blue:tr/inv/templates/raiser
execute if data storage blue:trims inventory[{id:"minecraft:sentry_armor_trim_smithing_template"}] run function blue:tr/inv/templates/sentry
execute if data storage blue:trims inventory[{id:"minecraft:spire_armor_trim_smithing_template"}] run function blue:tr/inv/templates/spire
execute if data storage blue:trims inventory[{id:"minecraft:coast_armor_trim_smithing_template"}] run function blue:tr/inv/templates/coast
execute if data storage blue:trims inventory[{id:"minecraft:snout_armor_trim_smithing_template"}] run function blue:tr/inv/templates/snout
execute if data storage blue:trims inventory[{id:"minecraft:ward_armor_trim_smithing_template"}] run function blue:tr/inv/templates/ward
execute if data storage blue:trims inventory[{id:"minecraft:dune_armor_trim_smithing_template"}] run function blue:tr/inv/templates/dune
execute if data storage blue:trims inventory[{id:"minecraft:wild_armor_trim_smithing_template"}] run function blue:tr/inv/templates/wild
execute if data storage blue:trims inventory[{id:"minecraft:tide_armor_trim_smithing_template"}] run function blue:tr/inv/templates/tide
execute if data storage blue:trims inventory[{id:"minecraft:host_armor_trim_smithing_template"}] run function blue:tr/inv/templates/host
execute if data storage blue:trims inventory[{id:"minecraft:eye_armor_trim_smithing_template"}] run function blue:tr/inv/templates/eye
execute if data storage blue:trims inventory[{id:"minecraft:rib_armor_trim_smithing_template"}] run function blue:tr/inv/templates/rib
execute if data storage blue:trims inventory[{id:"minecraft:vex_armor_trim_smithing_template"}] run function blue:tr/inv/templates/vex
scoreboard players set #.objective_temp blue.misc 0
execute if score #.tr.template_clearing blue.config matches 0 run advancement revoke @s only blue:tr/has_template req
execute if score #.tr.template_clearing blue.config matches 0 run return 0
data remove storage blue:trims inventory[{tag:{blue:{tr:{template:1b}}}}]
execute if entity @s[tag=blue.tr.wayfinder] if data storage blue:trims inventory[{id:"minecraft:wayfinder_armor_trim_smithing_template"}] unless score #.tr.template_clearing blue.config matches 2 store result score #.slot blue.misc run data get storage blue:trims inventory[{id:"minecraft:wayfinder_armor_trim_smithing_template"}].Slot
execute if entity @s[tag=blue.tr.silence] if data storage blue:trims inventory[{id:"minecraft:silence_armor_trim_smithing_template"}] unless score #.tr.template_clearing blue.config matches 2 store result score #.slot blue.misc run data get storage blue:trims inventory[{id:"minecraft:silence_armor_trim_smithing_template"}].Slot
execute if entity @s[tag=blue.tr.shaper] if data storage blue:trims inventory[{id:"minecraft:shaper_armor_trim_smithing_template"}] unless score #.tr.template_clearing blue.config matches 2 store result score #.slot blue.misc run data get storage blue:trims inventory[{id:"minecraft:shaper_armor_trim_smithing_template"}].Slot
execute if entity @s[tag=blue.tr.raiser] if data storage blue:trims inventory[{id:"minecraft:raiser_armor_trim_smithing_template"}] unless score #.tr.template_clearing blue.config matches 2 store result score #.slot blue.misc run data get storage blue:trims inventory[{id:"minecraft:raiser_armor_trim_smithing_template"}].Slot
execute if entity @s[tag=blue.tr.sentry] if data storage blue:trims inventory[{id:"minecraft:sentry_armor_trim_smithing_template"}] unless score #.tr.template_clearing blue.config matches 2 store result score #.slot blue.misc run data get storage blue:trims inventory[{id:"minecraft:sentry_armor_trim_smithing_template"}].Slot
execute if entity @s[tag=blue.tr.spire] if data storage blue:trims inventory[{id:"minecraft:spire_armor_trim_smithing_template"}] unless score #.tr.template_clearing blue.config matches 2 store result score #.slot blue.misc run data get storage blue:trims inventory[{id:"minecraft:spire_armor_trim_smithing_template"}].Slot
execute if entity @s[tag=blue.tr.coast] if data storage blue:trims inventory[{id:"minecraft:coast_armor_trim_smithing_template"}] unless score #.tr.template_clearing blue.config matches 2 store result score #.slot blue.misc run data get storage blue:trims inventory[{id:"minecraft:coast_armor_trim_smithing_template"}].Slot
execute if entity @s[tag=blue.tr.snout] if data storage blue:trims inventory[{id:"minecraft:snout_armor_trim_smithing_template"}] unless score #.tr.template_clearing blue.config matches 2 store result score #.slot blue.misc run data get storage blue:trims inventory[{id:"minecraft:snout_armor_trim_smithing_template"}].Slot
execute if entity @s[tag=blue.tr.ward] if data storage blue:trims inventory[{id:"minecraft:ward_armor_trim_smithing_template"}] unless score #.tr.template_clearing blue.config matches 2 store result score #.slot blue.misc run data get storage blue:trims inventory[{id:"minecraft:ward_armor_trim_smithing_template"}].Slot
execute if entity @s[tag=blue.tr.dune] if data storage blue:trims inventory[{id:"minecraft:dune_armor_trim_smithing_template"}] unless score #.tr.template_clearing blue.config matches 2 store result score #.slot blue.misc run data get storage blue:trims inventory[{id:"minecraft:dune_armor_trim_smithing_template"}].Slot
execute if entity @s[tag=blue.tr.wild] if data storage blue:trims inventory[{id:"minecraft:wild_armor_trim_smithing_template"}] unless score #.tr.template_clearing blue.config matches 2 store result score #.slot blue.misc run data get storage blue:trims inventory[{id:"minecraft:wild_armor_trim_smithing_template"}].Slot
execute if entity @s[tag=blue.tr.tide] if data storage blue:trims inventory[{id:"minecraft:tide_armor_trim_smithing_template"}] unless score #.tr.template_clearing blue.config matches 2 store result score #.slot blue.misc run data get storage blue:trims inventory[{id:"minecraft:tide_armor_trim_smithing_template"}].Slot
execute if entity @s[tag=blue.tr.host] if data storage blue:trims inventory[{id:"minecraft:host_armor_trim_smithing_template"}] unless score #.tr.template_clearing blue.config matches 2 store result score #.slot blue.misc run data get storage blue:trims inventory[{id:"minecraft:host_armor_trim_smithing_template"}].Slot
execute if entity @s[tag=blue.tr.eye] if data storage blue:trims inventory[{id:"minecraft:eye_armor_trim_smithing_template"}] unless score #.tr.template_clearing blue.config matches 2 store result score #.slot blue.misc run data get storage blue:trims inventory[{id:"minecraft:eye_armor_trim_smithing_template"}].Slot
execute if entity @s[tag=blue.tr.rib] if data storage blue:trims inventory[{id:"minecraft:rib_armor_trim_smithing_template"}] unless score #.tr.template_clearing blue.config matches 2 store result score #.slot blue.misc run data get storage blue:trims inventory[{id:"minecraft:rib_armor_trim_smithing_template"}].Slot
execute if entity @s[tag=blue.tr.vex] if data storage blue:trims inventory[{id:"minecraft:vex_armor_trim_smithing_template"}] unless score #.tr.template_clearing blue.config matches 2 store result score #.slot blue.misc run data get storage blue:trims inventory[{id:"minecraft:vex_armor_trim_smithing_template"}].Slot
execute if score #.slot blue.misc matches ..18 run function blue:tr/inv/templates/low
execute if score #.slot blue.misc matches 19.. run function blue:tr/inv/templates/high
advancement revoke @s only blue:tr/has_template req
scoreboard players reset #.slot blue.misc