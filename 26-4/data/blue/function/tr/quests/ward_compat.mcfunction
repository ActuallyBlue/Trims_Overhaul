execute on attacker if entity @s[type=creaking] store success score #.temp0 blue.misc run advancement grant @a[distance=..0.01,limit=1] only blue:tr/quests/ward_stored creaking
execute on attacker if entity @s[type=parched] store success score #.temp0 blue.misc run advancement grant @a[distance=..0.01,limit=1] only blue:tr/quests/ward_stored parched
execute on attacker if entity @s[type=frostbite] store success score #.temp0 blue.misc run advancement grant @a[distance=..0.01,limit=1] only blue:tr/quests/ward_stored frostbite
execute if entity @s[advancements={blue:tr/quests/ward_stored={creaking=true}}] run scoreboard players add #.temp blue.misc 1
execute if entity @s[advancements={blue:tr/quests/ward_stored={parched=true}}] run scoreboard players add #.temp blue.misc 1
execute if entity @s[advancements={blue:tr/quests/ward_stored={frostbite=true}}] run scoreboard players add #.temp blue.misc 1