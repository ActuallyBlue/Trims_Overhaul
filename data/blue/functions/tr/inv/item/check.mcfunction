tag @s add blue.tr.checked
execute on origin if entity @s[gamemode=creative] run return 0
data modify storage blue:trims item set from entity @s
execute if data storage blue:trims item{Age:5999s} run return 0
execute if data storage blue:trims item.Item.tag.blue.tr.trophy{valid:1b} run function blue:tr/inv/item/quick_return
execute if data storage blue:trims item.Item.tag.Trim run function blue:tr/inv/item/armor_tag
data modify entity b163102f-0-0-0-100000000 HandItems[0] set from storage blue:trims item.Item
execute as b163102f-0-0-0-100000000 store success score #.temp blue.misc if predicate blue:tr/hold_weapon
execute if score #.temp blue.misc matches 1 if score #.tr.ability_shortcuts blue.config matches 2..3 run function blue:tr/inv/item/shortcut
execute as b163102f-0-0-0-100000000 unless predicate blue:tr/hold_template run return 0
data remove storage blue:trims merge.item_data.Owner
execute if score #.tr.template_clearing blue.config matches 1.. run data modify storage blue:trims merge.item_data.Owner set from storage blue:trims item.Thrower
data modify entity @s {} merge from storage blue:trims merge.item_data
execute if score #.tr.template_clearing blue.config matches 0 run return 0
execute on origin run tag @s add blue.tr.quick_return
tp @s @a[tag=blue.tr.quick_return,limit=1]
tag @a[tag=blue.tr.quick_return,limit=1] remove blue.tr.quick_return
execute unless data storage blue:trims item.Item.tag.blue.tr{template:1b} run return 0
tag @s add blue.tr.return
schedule function blue:tr/inv/item/find_store 5s
execute if data storage blue:trims item.Item{id:"minecraft:wayfinder_armor_trim_smithing_template"} at @s run tp @s @p[tag=blue.tr.wayfinder]
execute if data storage blue:trims item.Item{id:"minecraft:silence_armor_trim_smithing_template"} at @s run tp @s @p[tag=blue.tr.silence]
execute if data storage blue:trims item.Item{id:"minecraft:shaper_armor_trim_smithing_template"} at @s run tp @s @p[tag=blue.tr.shaper]
execute if data storage blue:trims item.Item{id:"minecraft:raiser_armor_trim_smithing_template"} at @s run tp @s @p[tag=blue.tr.raiser]
execute if data storage blue:trims item.Item{id:"minecraft:sentry_armor_trim_smithing_template"} at @s run tp @s @p[tag=blue.tr.sentry]
execute if data storage blue:trims item.Item{id:"minecraft:spire_armor_trim_smithing_template"} at @s run tp @s @p[tag=blue.tr.spire]
execute if data storage blue:trims item.Item{id:"minecraft:coast_armor_trim_smithing_template"} at @s run tp @s @p[tag=blue.tr.coast]
execute if data storage blue:trims item.Item{id:"minecraft:snout_armor_trim_smithing_template"} at @s run tp @s @p[tag=blue.tr.snout]
execute if data storage blue:trims item.Item{id:"minecraft:ward_armor_trim_smithing_template"} at @s run tp @s @p[tag=blue.tr.ward]
execute if data storage blue:trims item.Item{id:"minecraft:dune_armor_trim_smithing_template"} at @s run tp @s @p[tag=blue.tr.dune]
execute if data storage blue:trims item.Item{id:"minecraft:wild_armor_trim_smithing_template"} at @s run tp @s @p[tag=blue.tr.wild]
execute if data storage blue:trims item.Item{id:"minecraft:tide_armor_trim_smithing_template"} at @s run tp @s @p[tag=blue.tr.tide]
execute if data storage blue:trims item.Item{id:"minecraft:host_armor_trim_smithing_template"} at @s run tp @s @p[tag=blue.tr.host]
execute if data storage blue:trims item.Item{id:"minecraft:eye_armor_trim_smithing_template"} at @s run tp @s @p[tag=blue.tr.eye]
execute if data storage blue:trims item.Item{id:"minecraft:rib_armor_trim_smithing_template"} at @s run tp @s @p[tag=blue.tr.rib]
execute if data storage blue:trims item.Item{id:"minecraft:vex_armor_trim_smithing_template"} at @s run tp @s @p[tag=blue.tr.vex]