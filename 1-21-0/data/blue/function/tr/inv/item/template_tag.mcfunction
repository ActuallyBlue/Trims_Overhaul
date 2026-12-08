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
execute unless items entity @s contents *[custom_data~{blue:{tr:{template:1b}}}] run return fail
tag @s add blue.tr.return
schedule function blue:tr/inv/item/find_store 5s
execute if items entity @s contents silence_armor_trim_smithing_template run return run function blue:tr/inv/item/tag {trim:"silence"}
execute if items entity @s contents shaper_armor_trim_smithing_template run return run function blue:tr/inv/item/tag {trim:"shaper"}
execute if items entity @s contents spire_armor_trim_smithing_template run return run function blue:tr/inv/item/tag {trim:"spire"}
execute if items entity @s contents wild_armor_trim_smithing_template run return run function blue:tr/inv/item/tag {trim:"wild"}
execute if items entity @s contents wayfinder_armor_trim_smithing_template run return run function blue:tr/inv/item/tag {trim:"wayfinder"}
execute if items entity @s contents tide_armor_trim_smithing_template run return run function blue:tr/inv/item/tag {trim:"tide"}
execute if items entity @s contents eye_armor_trim_smithing_template run return run function blue:tr/inv/item/tag {trim:"eye"}
execute if items entity @s contents rib_armor_trim_smithing_template run return run function blue:tr/inv/item/tag {trim:"rib"}
execute if items entity @s contents flow_armor_trim_smithing_template run return run function blue:tr/inv/item/tag {trim:"flow"}
execute if items entity @s contents bolt_armor_trim_smithing_template run return run function blue:tr/inv/item/tag {trim:"bolt"}
execute if items entity @s contents snout_armor_trim_smithing_template run return run function blue:tr/inv/item/tag {trim:"snout"}
execute if items entity @s contents dune_armor_trim_smithing_template run return run function blue:tr/inv/item/tag {trim:"dune"}
execute if items entity @s contents raiser_armor_trim_smithing_template run return run function blue:tr/inv/item/tag {trim:"raiser"}
execute if items entity @s contents host_armor_trim_smithing_template run return run function blue:tr/inv/item/tag {trim:"host"}
execute if items entity @s contents coast_armor_trim_smithing_template run return run function blue:tr/inv/item/tag {trim:"coast"}
execute if items entity @s contents sentry_armor_trim_smithing_template run return run function blue:tr/inv/item/tag {trim:"sentry"}
execute if items entity @s contents vex_armor_trim_smithing_template run return run function blue:tr/inv/item/tag {trim:"vex"}
execute if items entity @s contents ward_armor_trim_smithing_template run function blue:tr/inv/item/tag {trim:"ward"}