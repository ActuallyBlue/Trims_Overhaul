execute if entity @s[tag=blue.tr.trim.spire] run function blue:tr/inv/mats/quartz
advancement grant @s[advancements={blue:tr/display/amethyst=false}] only blue:tr/display/amethyst
schedule function blue:tr/delayed/amethyst 1t
tag @s add blue.tr.mats.amethyst
tag @s add blue.tr.mats.set