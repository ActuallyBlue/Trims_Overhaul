tag @s add blue.tr.checked
execute if score #.tr.ability_shortcuts blue.config matches 2..3 if items entity @s contents #blue:tr/weapons run return run function blue:tr/inv/item/shortcut
execute if items entity @s contents #blue:tr/templates run return run function blue:tr/inv/item/template_tag
execute if items entity @s contents *[custom_data~{blue:{tr:{trophy:{valid:1b}}}}] run return run function blue:tr/inv/item/quick_return
execute unless items entity @s contents *[trim] run return fail
execute on origin run advancement grant @s only blue:tr/inv_checks
execute on origin if entity @s[gamemode=creative] run return fail
execute if data entity @s {Age:5999s} run return run kill
data remove storage blue:trims merge.item_data.Owner
execute if score #.tr.template_clearing blue.config matches 1.. run data modify storage blue:trims merge.item_data.Owner set from entity @s Thrower
data modify entity @s {} merge from storage blue:trims merge.item_data
execute if score #.tr.template_clearing blue.config matches 0 run return fail
execute on origin run tag @s add blue.tr.quick_return
tp @s @a[tag=blue.tr.quick_return,limit=1]
tag @a[tag=blue.tr.quick_return,limit=1] remove blue.tr.quick_return
tag @s add blue.tr.armor
tag @s add blue.tr.return
schedule function blue:tr/inv/item/find_store 5s
execute if items entity @s contents *[trim~{pattern:"silence"}] run return run function blue:tr/inv/item/tag {trim:"silence"}
execute if items entity @s contents *[trim~{pattern:"shaper"}] run return run function blue:tr/inv/item/tag {trim:"shaper"}
execute if items entity @s contents *[trim~{pattern:"spire"}] run return run function blue:tr/inv/item/tag {trim:"spire"}
execute if items entity @s contents *[trim~{pattern:"wild"}] run return run function blue:tr/inv/item/tag {trim:"wild"}
execute if items entity @s contents *[trim~{pattern:"wayfinder"}] run return run function blue:tr/inv/item/tag {trim:"wayfinder"}
execute if items entity @s contents *[trim~{pattern:"tide"}] run return run function blue:tr/inv/item/tag {trim:"tide"}
execute if items entity @s contents *[trim~{pattern:"eye"}] run return run function blue:tr/inv/item/tag {trim:"eye"}
execute if items entity @s contents *[trim~{pattern:"rib"}] run return run function blue:tr/inv/item/tag {trim:"rib"}
execute if items entity @s contents *[trim~{pattern:"flow"}] run return run function blue:tr/inv/item/tag {trim:"flow"}
execute if items entity @s contents *[trim~{pattern:"bolt"}] run return run function blue:tr/inv/item/tag {trim:"bolt"}
execute if items entity @s contents *[trim~{pattern:"snout"}] run return run function blue:tr/inv/item/tag {trim:"snout"}
execute if items entity @s contents *[trim~{pattern:"dune"}] run return run function blue:tr/inv/item/tag {trim:"dune"}
execute if items entity @s contents *[trim~{pattern:"raiser"}] run return run function blue:tr/inv/item/tag {trim:"raiser"}
execute if items entity @s contents *[trim~{pattern:"host"}] run return run function blue:tr/inv/item/tag {trim:"host"}
execute if items entity @s contents *[trim~{pattern:"coast"}] run return run function blue:tr/inv/item/tag {trim:"coast"}
execute if items entity @s contents *[trim~{pattern:"sentry"}] run return run function blue:tr/inv/item/tag {trim:"sentry"}
execute if items entity @s contents *[trim~{pattern:"vex"}] run return run function blue:tr/inv/item/tag {trim:"vex"}
execute if items entity @s contents *[trim~{pattern:"ward"}] run function blue:tr/inv/item/tag {trim:"ward"}