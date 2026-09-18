$execute at @s run particle item{item:$(trim)_armor_trim_smithing_template} ~ ~0.4 ~ 0.1 0.1 0.1 0.06 12
$tp @s @p[tag=blue.tr.$(trim)]
$tag @s add blue.tr.$(trim)_item