summon marker ~ ~ ~ {Tags:["smithed.entity","smithed.strict","blue.tr.bolt.block","blue.tr.bolt.electrified"]}
scoreboard players set #.electrified blue.misc 1
scoreboard players set #.cast blue.misc -40
particle electric_spark ~ ~ ~ 0.45 0.45 0.45 0.4 24
playsound entity.firework_rocket.twinkle player @a[distance=..20] ~ ~ ~ 1 1.1