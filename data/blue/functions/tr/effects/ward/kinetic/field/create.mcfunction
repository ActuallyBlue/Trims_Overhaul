execute summon marker run function blue:tr/effects/ward/kinetic/field/summon
schedule function blue:tr/effects/ward/kinetic/field/loop 1t
playsound entity.minecart.riding player @a[distance=..40] ~ ~ ~ 1.1 2
scoreboard players set #.cast blue.misc 0
execute anchored feet rotated ~ 0 positioned ^2.25 ^ ^-0.1 run function blue:tr/effects/ward/kinetic/field/expand