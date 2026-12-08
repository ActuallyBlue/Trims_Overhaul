execute if score #.spire.origin_tp blue.config matches 0 run title @s actionbar {"translate":"blue.tr.spire_disabled","fallback":"Spire's ability to teleport to the End is disabled"}
execute if score #.spire.origin_tp blue.config matches 0 run return 0
execute if score @s blue.tr.primary_data matches ..-600 run function blue:tr/effects/spire/plunge/end
scoreboard players set @s blue.tr.secondary_cooldown 1
tp @s ~ -18 ~
effect clear @s levitation
effect give @s glowing 6 0 true
effect give @s slow_falling 15 0
effect give @s levitation 10 12 true
scoreboard players reset @s blue.tr.fourth_data
playsound entity.illusioner.mirror_move player @a[x=0] ~ -16 ~ 6 0.5
execute in overworld run particle reverse_portal ~ ~ ~ 0.25 0.25 0.25 5 64
particle reverse_portal ~ -18 ~ 0.25 0.5 0.25 2 64