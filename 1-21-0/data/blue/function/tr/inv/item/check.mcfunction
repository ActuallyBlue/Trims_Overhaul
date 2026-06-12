tag @s add blue.tr.checked
execute if score #.tr.ability_shortcuts blue.config matches 2..3 if items entity @s contents #blue:tr/weapons run return run function blue:tr/inv/item/shortcut
execute if items entity @s contents #blue:tr/templates run return run function blue:tr/inv/item/template_tag
execute unless items entity @s contents *[trim] run return fail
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
tag @s add blue.tr.armor
tag @s add blue.tr.return
schedule function blue:tr/inv/item/store 2t replace
execute if items entity @s contents *[trim~{pattern:"silence"}] run tp @s @p[tag=blue.tr.silence]
execute if items entity @s contents *[trim~{pattern:"silence"}] run return run tag @s add blue.tr.silence_item
execute if items entity @s contents *[trim~{pattern:"shaper"}] run tp @s @p[tag=blue.tr.shaper]
execute if items entity @s contents *[trim~{pattern:"shaper"}] run return run tag @s add blue.tr.shaper_item
execute if items entity @s contents *[trim~{pattern:"spire"}] run tp @s @p[tag=blue.tr.spire]
execute if items entity @s contents *[trim~{pattern:"spire"}] run return run tag @s add blue.tr.spire_item
execute if items entity @s contents *[trim~{pattern:"wild"}] run tp @s @p[tag=blue.tr.wild]
execute if items entity @s contents *[trim~{pattern:"wild"}] run return run tag @s add blue.tr.wild_item
execute if items entity @s contents *[trim~{pattern:"wayfinder"}] run tp @s @p[tag=blue.tr.wayfinder]
execute if items entity @s contents *[trim~{pattern:"wayfinder"}] run return run tag @s add blue.tr.wayfinder_item
execute if items entity @s contents *[trim~{pattern:"tide"}] run tp @s @p[tag=blue.tr.tide]
execute if items entity @s contents *[trim~{pattern:"tide"}] run return run tag @s add blue.tr.tide_item
execute if items entity @s contents *[trim~{pattern:"eye"}] run tp @s @p[tag=blue.tr.eye]
execute if items entity @s contents *[trim~{pattern:"eye"}] run return run tag @s add blue.tr.eye_item
execute if items entity @s contents *[trim~{pattern:"rib"}] run tp @s @p[tag=blue.tr.rib]
execute if items entity @s contents *[trim~{pattern:"rib"}] run return run tag @s add blue.tr.rib_item
execute if items entity @s contents *[trim~{pattern:"flow"}] run tp @s @p[tag=blue.tr.flow]
execute if items entity @s contents *[trim~{pattern:"flow"}] run return run tag @s add blue.tr.flow_item
execute if items entity @s contents *[trim~{pattern:"bolt"}] run tp @s @p[tag=blue.tr.bolt]
execute if items entity @s contents *[trim~{pattern:"bolt"}] run return run tag @s add blue.tr.bolt_item
execute if items entity @s contents *[trim~{pattern:"snout"}] run tp @s @p[tag=blue.tr.snout]
execute if items entity @s contents *[trim~{pattern:"snout"}] run return run tag @s add blue.tr.snout_item
execute if items entity @s contents *[trim~{pattern:"dune"}] run tp @s @p[tag=blue.tr.dune]
execute if items entity @s contents *[trim~{pattern:"dune"}] run return run tag @s add blue.tr.dune_item
execute if items entity @s contents *[trim~{pattern:"raiser"}] run tp @s @p[tag=blue.tr.raiser]
execute if items entity @s contents *[trim~{pattern:"raiser"}] run return run tag @s add blue.tr.raiser_item
execute if items entity @s contents *[trim~{pattern:"host"}] run tp @s @p[tag=blue.tr.host]
execute if items entity @s contents *[trim~{pattern:"host"}] run return run tag @s add blue.tr.host_item
execute if items entity @s contents *[trim~{pattern:"coast"}] run tp @s @p[tag=blue.tr.coast]
execute if items entity @s contents *[trim~{pattern:"coast"}] run return run tag @s add blue.tr.coast_item
execute if items entity @s contents *[trim~{pattern:"sentry"}] run tp @s @p[tag=blue.tr.sentry]
execute if items entity @s contents *[trim~{pattern:"sentry"}] run return run tag @s add blue.tr.sentry_item
execute if items entity @s contents *[trim~{pattern:"vex"}] run tp @s @p[tag=blue.tr.vex]
execute if items entity @s contents *[trim~{pattern:"vex"}] run return run tag @s add blue.tr.vex_item
execute if items entity @s contents *[trim~{pattern:"ward"}] run tp @s @p[tag=blue.tr.ward]
execute if items entity @s contents *[trim~{pattern:"ward"}] run tag @s add blue.tr.ward_item