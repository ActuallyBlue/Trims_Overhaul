execute if score #.temp blue.misc matches 46..58 if score #.2 blue.misc matches 0 run particle electric_spark ~ ~1 ~ 1 1 1 0.3 36
execute if score #.temp blue.misc matches 8 as @e[tag=blue.tr.completion.bolt.bulb1,predicate=blue:shared/id_link,distance=..9,type=block_display,limit=1] positioned as @s run return run function blue:tr/completion/z/bolt/light {pitch:0.7}
execute if score #.temp blue.misc matches 14 as @e[tag=blue.tr.completion.bolt.bulb2,predicate=blue:shared/id_link,distance=..9,type=block_display,limit=1] positioned as @s run return run function blue:tr/completion/z/bolt/light {pitch:0.8}
execute if score #.temp blue.misc matches 20 as @e[tag=blue.tr.completion.bolt.bulb3,predicate=blue:shared/id_link,distance=..9,type=block_display,limit=1] positioned as @s run return run function blue:tr/completion/z/bolt/light {pitch:0.9}
execute if score #.temp blue.misc matches 26 as @e[tag=blue.tr.completion.bolt.bulb4,predicate=blue:shared/id_link,distance=..9,type=block_display,limit=1] positioned as @s run return run function blue:tr/completion/z/bolt/light {pitch:1.0}
execute if score #.temp blue.misc matches 32 as @e[tag=blue.tr.completion.bolt.bulb5,predicate=blue:shared/id_link,distance=..9,type=block_display,limit=1] positioned as @s run return run function blue:tr/completion/z/bolt/light {pitch:1.1}
execute if score #.temp blue.misc matches 38 as @e[tag=blue.tr.completion.bolt.bulb6,predicate=blue:shared/id_link,distance=..9,type=block_display,limit=1] positioned as @s run return run function blue:tr/completion/z/bolt/light {pitch:1.2}
execute if score #.temp blue.misc matches 46 run return run tp @e[tag=blue.tr.completion.bolt,predicate=blue:shared/id_link,distance=..9,type=block_display,limit=6] ~ ~2 ~
execute if score #.temp blue.misc matches 48 run return run playsound block.trial_spawner.detect_player player @a[distance=..40] ~ ~ ~ 2 1.2
execute unless score #.temp blue.misc matches 54.. run return fail
execute as @a[predicate=blue:shared/id_link,limit=1] run function blue:tr/completion/bolt
playsound block.trial_spawner.detect_player player @a[distance=..50] ~ ~ ~ 2.5 0.8
playsound entity.lightning_bolt.thunder player @a[distance=..50] ~ ~ ~ 2.5 2
playsound entity.lightning_bolt.thunder player @a[distance=..50] ~ ~ ~ 2.5 2
playsound entity.lightning_bolt.impact player @a[distance=..40] ~ ~ ~ 2 1.4
particle trial_spawner_detection ~ ~1 ~ 2 1.5 2 0 140
particle wax_off ~ ~1 ~ 0.5 0.5 0.5 30 520 force
particle wax_off ~ ~5 ~ 0.3 10 0.3 3 130 force
function blue:tr/effects/flash {args:" ~ ~0.5 ~"}
particle wax_on ~ ~1 ~ 3 2 3 0 110
kill @e[tag=blue.tr.completion.bolt,predicate=blue:shared/id_link]