execute on origin if entity @s[tag=blue.tr.current_tick,predicate=!blue:shared/is_sneaking] run scoreboard players set #.temp blue.misc -253
execute unless score #.temp blue.misc matches -253 run return 0
execute on origin if entity @s[tag=blue.tr.spire.breath_cooldown] run scoreboard players set #.temp blue.misc -444
execute if score #.temp blue.misc matches -444 run function blue:tr/inv/item/quick_return
execute if score #.temp blue.misc matches -444 run return 0
scoreboard players reset #.temp blue.misc
execute positioned 0.0 0.1 0.0 positioned ^ ^ ^1 summon marker run function blue:shared/shootfacing
execute on origin run tag @s add blue.tr.spire.breath_cooldown
scoreboard players set #.tr.entity_exists blue.misc 1
data merge entity @s {Invulnerable:1b,Age:5740s,PickupDelay:32767s,Tags:["blue.tr.checked","blue.tr.blast-o-breath","blue.tr.entity","blue.tr.deflectable"]}
data modify entity @s Motion set from storage blue:shared Pos
playsound entity.witch.throw player @a[distance=..40] ^ ^ ^0.5 1.5 0.5