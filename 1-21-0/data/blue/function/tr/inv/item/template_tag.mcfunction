execute on origin if entity @s[gamemode=creative] run return fail
execute if data entity @s {Age:5999s} run return run kill
data remove storage blue:trims merge.item_data.Owner
execute if score #.tr.template_clearing blue.config matches 1.. run data modify storage blue:trims merge.item_data.Owner set from entity @s Thrower
data modify entity @s {} merge from storage blue:trims merge.item_data
execute unless data entity @s Thrower run data modify entity @s PickupDelay set value 0s
execute if score #.tr.template_clearing blue.config matches 0 run return fail
execute on origin run tag @s add blue.tr.quick_return
tp @s @a[tag=blue.tr.quick_return,limit=1]
tag @a[tag=blue.tr.quick_return,limit=1] remove blue.tr.quick_return
execute unless items entity @s contents *[custom_data~{blue:{trim:1b}}] run return fail
tag @s add blue.tr.return
schedule function blue:tr/inv/item/store 2t replace
execute if items entity @s contents silence_armor_trim_smithing_template run tp @s @p[tag=blue.tr.silence]
execute if items entity @s contents silence_armor_trim_smithing_template run return run tag @s add blue.tr.silence_item
execute if items entity @s contents shaper_armor_trim_smithing_template run tp @s @p[tag=blue.tr.shaper]
execute if items entity @s contents shaper_armor_trim_smithing_template run return run tag @s add blue.tr.shaper_item
execute if items entity @s contents spire_armor_trim_smithing_template run tp @s @p[tag=blue.tr.spire]
execute if items entity @s contents spire_armor_trim_smithing_template run return run tag @s add blue.tr.spire_item
execute if items entity @s contents wild_armor_trim_smithing_template run tp @s @p[tag=blue.tr.wild]
execute if items entity @s contents wild_armor_trim_smithing_template run return run tag @s add blue.tr.wild_item
execute if items entity @s contents wayfinder_armor_trim_smithing_template run tp @s @p[tag=blue.tr.wayfinder]
execute if items entity @s contents wayfinder_armor_trim_smithing_template run return run tag @s add blue.tr.wayfinder_item
execute if items entity @s contents tide_armor_trim_smithing_template run tp @s @p[tag=blue.tr.tide]
execute if items entity @s contents tide_armor_trim_smithing_template run return run tag @s add blue.tr.tide_item
execute if items entity @s contents eye_armor_trim_smithing_template run tp @s @p[tag=blue.tr.eye]
execute if items entity @s contents eye_armor_trim_smithing_template run return run tag @s add blue.tr.eye_item
execute if items entity @s contents rib_armor_trim_smithing_template run tp @s @p[tag=blue.tr.rib]
execute if items entity @s contents rib_armor_trim_smithing_template run return run tag @s add blue.tr.rib_item
execute if items entity @s contents bolt_armor_trim_smithing_template run tp @s @p[tag=blue.tr.bolt]
execute if items entity @s contents bolt_armor_trim_smithing_template run return run tag @s add blue.tr.bolt_item
execute if items entity @s contents flow_armor_trim_smithing_template run tp @s @p[tag=blue.tr.flow]
execute if items entity @s contents flow_armor_trim_smithing_template run return run tag @s add blue.tr.flow_item
execute if items entity @s contents snout_armor_trim_smithing_template run tp @s @p[tag=blue.tr.snout]
execute if items entity @s contents snout_armor_trim_smithing_template run return run tag @s add blue.tr.snout_item
execute if items entity @s contents dune_armor_trim_smithing_template run tp @s @p[tag=blue.tr.dune]
execute if items entity @s contents dune_armor_trim_smithing_template run return run tag @s add blue.tr.dune_item
execute if items entity @s contents raiser_armor_trim_smithing_template run tp @s @p[tag=blue.tr.raiser]
execute if items entity @s contents raiser_armor_trim_smithing_template run return run tag @s add blue.tr.raiser_item
execute if items entity @s contents host_armor_trim_smithing_template run tp @s @p[tag=blue.tr.host]
execute if items entity @s contents host_armor_trim_smithing_template run return run tag @s add blue.tr.host_item
execute if items entity @s contents coast_armor_trim_smithing_template run tp @s @p[tag=blue.tr.coast]
execute if items entity @s contents coast_armor_trim_smithing_template run return run tag @s add blue.tr.coast_item
execute if items entity @s contents sentry_armor_trim_smithing_template run tp @s @p[tag=blue.tr.sentry]
execute if items entity @s contents sentry_armor_trim_smithing_template run return run tag @s add blue.tr.sentry_item
execute if items entity @s contents vex_armor_trim_smithing_template run tp @s @p[tag=blue.tr.vex]
execute if items entity @s contents vex_armor_trim_smithing_template run return run tag @s add blue.tr.vex_item
execute if items entity @s contents ward_armor_trim_smithing_template run tp @s @p[tag=blue.tr.ward]
execute if items entity @s contents ward_armor_trim_smithing_template run tag @s add blue.tr.ward_item