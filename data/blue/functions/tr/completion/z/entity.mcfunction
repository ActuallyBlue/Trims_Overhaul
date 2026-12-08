schedule function blue:tr/completion/z/loop 1t
scoreboard players operation #.link blue.id = @s blue.id
execute store result score #.temp blue.misc run scoreboard players add @s blue.misc 1
execute if score #.temp blue.misc matches 100.. run kill @e[tag=blue.tr.completion.entity,predicate=blue:shared/id_link]
execute if entity @s[tag=blue.tr.completion.coast] run function blue:tr/completion/z/coast/vfx
execute if entity @s[tag=blue.tr.completion.dune] positioned as @a[predicate=blue:shared/id_link,distance=..128,limit=1] run function blue:tr/completion/z/dune/vfx
execute if entity @s[tag=blue.tr.completion.eye] positioned as @a[predicate=blue:shared/id_link,distance=..128,limit=1] run function blue:tr/completion/z/eye/vfx
execute if entity @s[tag=blue.tr.completion.host] positioned as @a[predicate=blue:shared/id_link,distance=..128,limit=1] run function blue:tr/completion/z/host/vfx
execute if entity @s[tag=blue.tr.completion.raiser] run function blue:tr/completion/z/raiser/vfx
execute if entity @s[tag=blue.tr.completion.rib] run function blue:tr/completion/z/rib/vfx
execute if entity @s[tag=blue.tr.completion.sentry] run function blue:tr/completion/z/sentry/vfx
execute if entity @s[tag=blue.tr.completion.shaper] positioned as @a[predicate=blue:shared/id_link,distance=..128,limit=1] run function blue:tr/completion/z/shaper/vfx
execute if entity @s[tag=blue.tr.completion.silence] positioned as @a[predicate=blue:shared/id_link,distance=..128,limit=1] run function blue:tr/completion/z/silence/vfx
execute if entity @s[tag=blue.tr.completion.snout] run function blue:tr/completion/z/snout/vfx
execute if entity @s[tag=blue.tr.completion.spire] run function blue:tr/completion/z/spire/vfx
execute if entity @s[tag=blue.tr.completion.tide] run function blue:tr/completion/z/tide/vfx
execute if entity @s[tag=blue.tr.completion.vex] run function blue:tr/completion/z/vex/vfx
execute if entity @s[tag=blue.tr.completion.ward] run function blue:tr/completion/z/ward/vfx
execute if entity @s[tag=blue.tr.completion.wayfinder] run function blue:tr/completion/z/wayfinder/vfx
execute if entity @s[tag=blue.tr.completion.wild] positioned as @a[predicate=blue:shared/id_link,distance=..128,limit=1] run function blue:tr/completion/z/wild/vfx