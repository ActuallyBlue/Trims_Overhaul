execute on origin run advancement grant @s only blue:tr/inv_checks
data remove storage blue:trims merge.item_data.Owner
execute if score #.tr.template_clearing blue.config matches 1.. run data modify storage blue:trims merge.item_data.Owner set from storage blue:trims item.Thrower
data modify entity @s {} merge from storage blue:trims merge.item_data
execute if score #.tr.template_clearing blue.config matches 0 run return 0
execute on origin run tag @s add blue.tr.quick_return
tp @s @a[tag=blue.tr.quick_return,limit=1]
tag @a[tag=blue.tr.quick_return,limit=1] remove blue.tr.quick_return
tag @s add blue.tr.armor
tag @s add blue.tr.return
schedule function blue:tr/inv/item/find_store 5s
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:wayfinder"} at @s run tp @s @p[tag=blue.tr.wayfinder]
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:silence"} at @s run tp @s @p[tag=blue.tr.silence]
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:shaper"} at @s run tp @s @p[tag=blue.tr.shaper]
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:raiser"} at @s run tp @s @p[tag=blue.tr.raiser]
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:sentry"} at @s run tp @s @p[tag=blue.tr.sentry]
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:spire"} at @s run tp @s @p[tag=blue.tr.spire]
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:coast"} at @s run tp @s @p[tag=blue.tr.coast]
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:snout"} at @s run tp @s @p[tag=blue.tr.snout]
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:ward"} at @s run tp @s @p[tag=blue.tr.ward]
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:dune"} at @s run tp @s @p[tag=blue.tr.dune]
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:wild"} at @s run tp @s @p[tag=blue.tr.wild]
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:tide"} at @s run tp @s @p[tag=blue.tr.tide]
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:host"} at @s run tp @s @p[tag=blue.tr.host]
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:eye"} at @s run tp @s @p[tag=blue.tr.eye]
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:rib"} at @s run tp @s @p[tag=blue.tr.rib]
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:vex"} at @s run tp @s @p[tag=blue.tr.vex]