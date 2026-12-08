$execute at @s[tag=blue.tr.trim.$(trim)] run function blue:tr/inv/untrim/direct
$tellraw @a [{"text":"- ","color":"dark_gray"},{"translate":"blue.tr.lost_trim","fallback":"%s has lost their ownership over %s","color":"gray","with":[{"selector":"@s"},{"storage":"blue:trims","nbt":"translations[{trim:\"$(trim)\"}]","interpret":true}]}]
$execute at @s as @e[type=item,distance=..4] if items entity @s contents $(trim)_armor_trim_smithing_template run kill
$clear @s $(trim)_armor_trim_smithing_template
$tag @s remove blue.tr.$(trim)
$execute unless items entity @s enderchest.* *[trim~{pattern:$(trim)}] unless items entity @s enderchest.* $(trim)_armor_trim_smithing_template run return fail
$function blue:tr/debug/revoke/z/enderchest {trim:"$(trim)"}