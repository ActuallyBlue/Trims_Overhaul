effect give @s[type=player] darkness 2 0 true
effect give @s[type=player] nausea 6 0 true
execute in overworld run tp @s ~ 370 ~
execute in overworld run particle reverse_portal ~ 370 ~ 0.3 0.4 0.3 0.2 12 force
execute in overworld run playsound entity.illusioner.mirror_move player @s ~ 375 ~ 8 0.8
execute if entity @s[scores={blue.tr.current_trim=11,blue.tr.primary_data=..-3600}] store result score @s blue.tr.schedule_context run schedule function blue:tr/effects/spire/aperture/pre_plunge_down 2t
execute if score #.spire.aperture_vfx blue.misc matches 0 run return fail
particle reverse_portal ~ ~2 ~ 0.3 0.4 0.3 0.2 12 force
playsound entity.illusioner.mirror_move player @a[x=0] ~ -58 ~ 14 1
schedule function blue:tr/effects/spire/aperture/effect_cooldown 10t
scoreboard players set #.spire.aperture_vfx blue.misc 0