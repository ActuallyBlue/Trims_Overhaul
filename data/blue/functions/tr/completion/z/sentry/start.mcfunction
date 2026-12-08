execute if score #.tr.repeat_objective_completion blue.config matches 1 if score #.tr.sentry_completed blue.config matches 1.. run scoreboard players operation #.tr.sentry_completed blue.config = #.tr.objective_completion blue.config
execute unless score #.tr.sentry_completed blue.config matches 1.. run scoreboard players operation #.tr.sentry_completed blue.config = #.tr.objective_completion blue.config
playsound item.goat_horn.sound.0 player @a[distance=..32] ~ ~ ~ 1.5 0.9
playsound item.goat_horn.sound.0 player @a[distance=..32] ~ ~ ~ 1.5 0.9
playsound block.anvil.destroy player @a[distance=..32] ~ ~ ~ 1.5 1.5
particle crit ~ ~1 ~ 0.2 0.2 0.2 1.2 140
scoreboard players operation #.link blue.id = @s blue.id
summon item_display ~ ~9 ~ {Tags:["blue.tr.completion.root","blue.tr.completion.entity","blue.tr.completion.sentry"],brightness:{block:15,sky:15},interpolation_duration:14,item:{id:bell,Count:1b},view_range:10,transformation:{left_rotation:[0,0,0,1],right_rotation:[0,0,0,1],translation:[0,0,0],scale:[0,0,0]},billboard:"center"}
summon arrow ~ ~1 ~ {Tags:["blue.tr.completion.entity","blue.tr.completion.sentry","blue.tr.completion.sentry.arrow","smithed.strict"],Motion:[0.4d,0.9d,0d],NoGravity:1b,damage:0d,pickup:0b}
summon arrow ~ ~1 ~ {Tags:["blue.tr.completion.entity","blue.tr.completion.sentry","blue.tr.completion.sentry.arrow","smithed.strict"],Motion:[0.3d,0.9d,0.3d],NoGravity:1b,damage:0d,pickup:0b}
summon arrow ~ ~1 ~ {Tags:["blue.tr.completion.entity","blue.tr.completion.sentry","blue.tr.completion.sentry.arrow","smithed.strict"],Motion:[0d,0.9d,0.4d],NoGravity:1b,damage:0d,pickup:0b}
summon arrow ~ ~1 ~ {Tags:["blue.tr.completion.entity","blue.tr.completion.sentry","blue.tr.completion.sentry.arrow","smithed.strict"],Motion:[-0.3d,0.9d,0.3d],NoGravity:1b,damage:0d,pickup:0b}
summon arrow ~ ~1 ~ {Tags:["blue.tr.completion.entity","blue.tr.completion.sentry","blue.tr.completion.sentry.arrow","smithed.strict"],Motion:[-0.4d,0.9d,0d],NoGravity:1b,damage:0d,pickup:0b}
summon arrow ~ ~1 ~ {Tags:["blue.tr.completion.entity","blue.tr.completion.sentry","blue.tr.completion.sentry.arrow","smithed.strict"],Motion:[-0.3d,0.9d,-0.3d],NoGravity:1b,damage:0d,pickup:0b}
summon arrow ~ ~1 ~ {Tags:["blue.tr.completion.entity","blue.tr.completion.sentry","blue.tr.completion.sentry.arrow","smithed.strict"],Motion:[0d,0.9d,-0.4d],NoGravity:1b,damage:0d,pickup:0b}
summon arrow ~ ~1 ~ {Tags:["blue.tr.completion.entity","blue.tr.completion.sentry","blue.tr.completion.sentry.arrow","smithed.strict"],Motion:[0.3d,0.9d,-0.3d],NoGravity:1b,damage:0d,pickup:0b}
execute as @e[tag=blue.tr.completion.sentry,distance=..24] unless score @s blue.id matches 1.. run scoreboard players operation @s blue.id = #.link blue.id
schedule function blue:tr/completion/z/loop 1t