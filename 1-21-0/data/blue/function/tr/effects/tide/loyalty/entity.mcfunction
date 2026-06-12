schedule function blue:tr/effects/tide/loyalty/loop 1t
execute on origin if predicate {"condition":"any_of","terms":[{"condition":"entity_scores","entity":"this","scores":{"blue.tr.primary_cooldown":{"min":1}}},{"condition":"inverted","term":{"condition":"entity_scores","entity":"this","scores":{"blue.tr.third_data":{"min":1}}}},{"condition":"entity_properties","entity":"this","predicate":{"equipment":{"mainhand":{"items":"trident"}}}}]} run return fail
particle splash ~ ~ ~ 0.1 0.1 0.1 0.1 4 force
execute if data entity @s {DealtDamage:0b} run return run execute if entity @s[tag=!blue.tr.made_particle,nbt={inGround:1b}] run function blue:tr/effects/tide/loyalty/particle
tag @s remove blue.tr.tide.owned
tag @s add blue.tr.tide.checked
execute if dimension the_nether if predicate blue:r/20c run function blue:tr/effects/tide/loyalty/fizzle
execute on origin run tag @s add blue.tr.current_tick
execute unless score #.tide.cancel blue.misc matches 1 if block ~ ~ ~ water positioned ~ ~-0.7 ~ run function blue:tr/effects/tide/aquatic/burst/water
execute unless score #.tide.cancel blue.misc matches 1 positioned ~ ~-0.7 ~ run function blue:tr/effects/tide/aquatic/burst/normal
execute on origin run tag @s remove blue.tr.current_tick
scoreboard players reset #.tide.cancel blue.misc
execute on origin run function blue:tr/effects/tide/aquatic/display