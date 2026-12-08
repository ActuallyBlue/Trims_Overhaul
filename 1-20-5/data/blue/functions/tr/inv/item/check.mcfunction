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
execute if items entity @s contents *[trim~{pattern:"silence"}] at @s run return run tp @s @p[tag=blue.tr.silence]
execute if items entity @s contents *[trim~{pattern:"shaper"}] at @s run return run tp @s @p[tag=blue.tr.shaper]
execute if items entity @s contents *[trim~{pattern:"spire"}] at @s run return run tp @s @p[tag=blue.tr.spire]
execute if items entity @s contents *[trim~{pattern:"wild"}] at @s run return run tp @s @p[tag=blue.tr.wild]
execute if items entity @s contents *[trim~{pattern:"wayfinder"}] at @s run return run tp @s @p[tag=blue.tr.wayfinder]
execute if items entity @s contents *[trim~{pattern:"tide"}] at @s run return run tp @s @p[tag=blue.tr.tide]
execute if items entity @s contents *[trim~{pattern:"eye"}] at @s run return run tp @s @p[tag=blue.tr.eye]
execute if items entity @s contents *[trim~{pattern:"rib"}] at @s run return run tp @s @p[tag=blue.tr.rib]
execute if items entity @s contents *[trim~{pattern:"snout"}] at @s run return run tp @s @p[tag=blue.tr.snout]
execute if items entity @s contents *[trim~{pattern:"dune"}] at @s run return run tp @s @p[tag=blue.tr.dune]
execute if items entity @s contents *[trim~{pattern:"raiser"}] at @s run return run tp @s @p[tag=blue.tr.raiser]
execute if items entity @s contents *[trim~{pattern:"host"}] at @s run return run tp @s @p[tag=blue.tr.host]
execute if items entity @s contents *[trim~{pattern:"coast"}] at @s run return run tp @s @p[tag=blue.tr.coast]
execute if items entity @s contents *[trim~{pattern:"sentry"}] at @s run return run tp @s @p[tag=blue.tr.sentry]
execute if items entity @s contents *[trim~{pattern:"vex"}] at @s run return run tp @s @p[tag=blue.tr.vex]
execute if items entity @s contents *[trim~{pattern:"ward"}] at @s run tp @s @p[tag=blue.tr.ward]