function blue:tr/inv/unequip/scores
tag @s remove blue.tr.trim.wayfinder
function blue:tr/inv/unequip/attributes
execute if entity @s[tag=blue.tr.wayfinder.warping] run scoreboard players operation #.link blue.id = @s blue.id
execute if entity @s[tag=blue.tr.wayfinder.warping] as @e[tag=blue.tr.wayfinder.warp,predicate=blue:shared/id_link,type=marker] at @s run function blue:tr/effects/wayfinder/warp/remove
tag @s[tag=blue.tr.wayfinder.warping] remove blue.tr.wayfinder.warping