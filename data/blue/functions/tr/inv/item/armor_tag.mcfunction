data remove storage blue:trims merge.item_data.Owner
execute if score #.tr.template_clearing blue.config matches 1.. run data modify storage blue:trims merge.item_data.Owner set from storage blue:trims item.Thrower
data modify entity @s {} merge from storage blue:trims merge.item_data
execute if score #.tr.template_clearing blue.config matches 0 run return 0
execute on origin run tag @s add blue.tr.quick_return
tp @s @a[tag=blue.tr.quick_return,limit=1]
tag @a[tag=blue.tr.quick_return,limit=1] remove blue.tr.quick_return
tag @s add blue.tr.armor
tag @s add blue.tr.return
schedule function blue:tr/inv/item/store 2t replace
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:wayfinder"} at @s run tp @s @p[tag=blue.tr.wayfinder]
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:wayfinder"} run tag @s add blue.tr.wayfinder_item
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:silence"} at @s run tp @s @p[tag=blue.tr.silence]
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:silence"} run tag @s add blue.tr.silence_item
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:shaper"} at @s run tp @s @p[tag=blue.tr.shaper]
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:shaper"} run tag @s add blue.tr.shaper_item
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:raiser"} at @s run tp @s @p[tag=blue.tr.raiser]
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:raiser"} run tag @s add blue.tr.raiser_item
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:sentry"} at @s run tp @s @p[tag=blue.tr.sentry]
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:sentry"} run tag @s add blue.tr.sentry_item
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:spire"} at @s run tp @s @p[tag=blue.tr.spire]
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:spire"} run tag @s add blue.tr.spire_item
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:coast"} at @s run tp @s @p[tag=blue.tr.coast]
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:coast"} run tag @s add blue.tr.coast_item
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:snout"} at @s run tp @s @p[tag=blue.tr.snout]
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:snout"} run tag @s add blue.tr.snout_item
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:ward"} at @s run tp @s @p[tag=blue.tr.ward]
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:ward"} run tag @s add blue.tr.ward_item
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:dune"} at @s run tp @s @p[tag=blue.tr.dune]
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:dune"} run tag @s add blue.tr.dune_item
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:wild"} at @s run tp @s @p[tag=blue.tr.wild]
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:wild"} run tag @s add blue.tr.wild_item
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:tide"} at @s run tp @s @p[tag=blue.tr.tide]
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:tide"} run tag @s add blue.tr.tide_item
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:host"} at @s run tp @s @p[tag=blue.tr.host]
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:host"} run tag @s add blue.tr.host_item
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:eye"} at @s run tp @s @p[tag=blue.tr.eye]
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:eye"} run tag @s add blue.tr.eye_item
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:rib"} at @s run tp @s @p[tag=blue.tr.rib]
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:rib"} run tag @s add blue.tr.rib_item
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:vex"} at @s run tp @s @p[tag=blue.tr.vex]
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:vex"} run tag @s add blue.tr.vex_item