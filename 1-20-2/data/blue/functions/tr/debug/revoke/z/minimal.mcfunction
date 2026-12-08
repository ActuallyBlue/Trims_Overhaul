$tellraw @a [{"text":"- ","color":"dark_gray"},{"translate":"blue.tr.lost_trim","fallback":"%s has lost their ownership over %s","color":"gray","with":[{"selector":"@s"},{"storage":"blue:trims","nbt":"translations[{trim:\"$(trim)\"}]","interpret":true}]}]
$clear @s $(trim)_armor_trim_smithing_template
$tag @s remove blue.tr.$(trim)