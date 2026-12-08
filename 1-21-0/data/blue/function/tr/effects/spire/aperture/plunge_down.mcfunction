effect clear @s darkness
effect clear @s nausea
execute store success score #.gamemode_temp blue.misc if entity @s[gamemode=survival]
execute if entity @s[gamemode=adventure] run scoreboard players set #.gamemode_temp blue.misc 2
gamemode creative
tp @s @s
tp @s ~ ~998 ~
scoreboard players operation #.temp blue.misc = @s blue.tr.third_data
tag @a[tag=blue.tr.current_tick,limit=1] remove blue.tr.current_tick
function blue:tr/effects/spire/reversal/plummet
tp @s ~ ~ ~
execute if score #.gamemode_temp blue.misc matches 1 run gamemode survival
execute if score #.gamemode_temp blue.misc matches 2 run gamemode adventure
particle cloud ~ ~-1 ~ 0.1 0.2 0.1 0.5 32
particle end_rod ~ ~ ~ 0.4 0.4 0.4 0.5 64 force
particle dragon_breath ~ ~ ~ 0.4 0.4 0.4 0.2 64 force
execute if score #.temp blue.misc matches ..39 run playsound entity.ender_dragon.growl player @a[x=0] ~ ~ ~ 5 2
execute if score #.temp blue.misc matches ..39 run playsound entity.illusioner.cast_spell player @a[x=0] ~ ~ ~ 5 1
execute if score #.temp blue.misc matches 40.. run particle dragon_breath ~ ~ ~ 0.4 0.4 0.4 0.4 64 force @a[scores={blue.particles=1..}]
execute if score #.temp blue.misc matches 40..54 run playsound entity.ender_dragon.growl player @a[x=0] ~ ~ ~ 10 1.8
execute if score #.temp blue.misc matches 40..54 run playsound entity.illusioner.cast_spell player @a[x=0] ~ ~ ~ 10 0.9
execute if score #.temp blue.misc matches 55.. run particle dragon_breath ~ ~ ~ 0.4 0.4 0.4 0.8 128 force @a[scores={blue.particles=1..}]
execute if score #.temp blue.misc matches 55..69 run playsound entity.ender_dragon.growl player @a[x=0] ~ ~ ~ 20 1.4
execute if score #.temp blue.misc matches 55..69 run playsound entity.illusioner.cast_spell player @a[x=0] ~ ~ ~ 20 0.8
execute if score #.temp blue.misc matches 70.. run particle dragon_breath ~ ~ ~ 0.4 0.4 0.4 1.2 128 force
execute if score #.temp blue.misc matches 70.. run playsound entity.ender_dragon.growl player @a[x=0] ~ ~ ~ 30 1
execute if score #.temp blue.misc matches 70.. run playsound entity.illusioner.cast_spell player @a[x=0] ~ ~ ~ 30 0.7
scoreboard players set @s[scores={blue.tr.third_data=55..}] blue.tr.primary_data -4400
scoreboard players set @s[scores={blue.tr.third_data=..54}] blue.tr.primary_data -340