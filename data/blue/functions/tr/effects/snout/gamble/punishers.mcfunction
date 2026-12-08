title @s actionbar {"translate":"blue.tr.gamble.punishers","fallback":"Punishers","color":"dark_red"}
summon piglin_brute ^4 ^ ^ {Tags:["blue.tr.gamble.punisher"],HandItems:[{id:golden_axe,Count:1b},{id:golden_axe,Count:1b}],DeathLootTable:""}
summon piglin_brute ^-4 ^ ^ {Tags:["blue.tr.gamble.punisher"],HandItems:[{id:golden_axe,Count:1b},{id:golden_axe,Count:1b}],DeathLootTable:""}
execute as @e[tag=blue.tr.gamble.punisher_new,distance=..9,limit=2,type=piglin_brute] positioned as @s run function blue:tr/effects/snout/gamble/brutes
playsound entity.piglin_brute.converted_to_zombified player @a[distance=..40] ~ ~ ~ 1.5 0.75