$execute positioned ^ ^ ^0.1 if entity @s[distance=0.3..32] run function blue:tr/inv/transfer/raycast {trim:$(trim)}
$particle item{item:$(trim)_armor_trim_smithing_template} ~ ~1 ~ 0.1 0.1 0.1 0.05 2