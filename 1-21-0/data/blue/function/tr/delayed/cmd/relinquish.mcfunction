playsound ui.button.click player @s 0 -128 0 0 2 0.75
execute if score #.tr.disable_relinquishment blue.config matches 1 run return run tellraw @s {"translate":"blue.tr.relinquish.disabled","fallback":" Relinquishment is disabled on this server","color":"gray"}
execute if entity @s[tag=!blue.tr.relinquish_confirmation] run return run tellraw @s {"translate":"blue.tr.relinquish.no_confirmation","fallback":" Relinquishment confirmation invalid. Navigate to the personal owner list again.","color":"gray"}
scoreboard players set #.temp blue.misc -6812
tag @s remove blue.tr.relinquish_confirmation
execute if score #.temp Trims_Menu.BLUE matches 987601 if entity @s[tag=blue.tr.coast] run function blue:tr/debug/revoke/coast
execute if score #.temp Trims_Menu.BLUE matches 987602 if entity @s[tag=blue.tr.dune] run function blue:tr/debug/revoke/dune
execute if score #.temp Trims_Menu.BLUE matches 987603 if entity @s[tag=blue.tr.eye] run function blue:tr/debug/revoke/eye
execute if score #.temp Trims_Menu.BLUE matches 987604 if entity @s[tag=blue.tr.host] run function blue:tr/debug/revoke/host
execute if score #.temp Trims_Menu.BLUE matches 987605 if entity @s[tag=blue.tr.raiser] run function blue:tr/debug/revoke/raiser
execute if score #.temp Trims_Menu.BLUE matches 987606 if entity @s[tag=blue.tr.rib] run function blue:tr/debug/revoke/rib
execute if score #.temp Trims_Menu.BLUE matches 987607 if entity @s[tag=blue.tr.sentry] run function blue:tr/debug/revoke/sentry
execute if score #.temp Trims_Menu.BLUE matches 987608 if entity @s[tag=blue.tr.shaper] run function blue:tr/debug/revoke/shaper
execute if score #.temp Trims_Menu.BLUE matches 987609 if entity @s[tag=blue.tr.silence] run function blue:tr/debug/revoke/silence
execute if score #.temp Trims_Menu.BLUE matches 987610 if entity @s[tag=blue.tr.snout] run function blue:tr/debug/revoke/snout
execute if score #.temp Trims_Menu.BLUE matches 987611 if entity @s[tag=blue.tr.spire] run function blue:tr/debug/revoke/spire
execute if score #.temp Trims_Menu.BLUE matches 987612 if entity @s[tag=blue.tr.tide] run function blue:tr/debug/revoke/tide
execute if score #.temp Trims_Menu.BLUE matches 987613 if entity @s[tag=blue.tr.vex] run function blue:tr/debug/revoke/vex
execute if score #.temp Trims_Menu.BLUE matches 987614 if entity @s[tag=blue.tr.ward] run function blue:tr/debug/revoke/ward
execute if score #.temp Trims_Menu.BLUE matches 987615 if entity @s[tag=blue.tr.wayfinder] run function blue:tr/debug/revoke/wayfinder
execute if score #.temp Trims_Menu.BLUE matches 987616 if entity @s[tag=blue.tr.wild] run function blue:tr/debug/revoke/wild
execute if score #.temp Trims_Menu.BLUE matches 987617 if entity @s[tag=blue.tr.bolt] run function blue:tr/debug/revoke/bolt
execute if score #.temp Trims_Menu.BLUE matches 987618 if entity @s[tag=blue.tr.flow] run function blue:tr/debug/revoke/flow
execute unless score #.temp Trims_Menu.BLUE matches -6813 run tellraw @s {"translate":"blue.tr.relinquish.fail","fallback":" You don't own this trim. Confirm you used the correct 2 digits at the end.","color":"gray"}
execute unless score #.temp Trims_Menu.BLUE matches -6813 run stopsound @s player ui.button.click
scoreboard players reset #.temp blue.misc