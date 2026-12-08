execute if score #.tr.repeat_objective_completion blue.config matches 1 if score #.tr.eye_completed blue.config matches 1.. run scoreboard players operation #.tr.eye_completed blue.config = #.tr.objective_completion blue.config
execute unless score #.tr.eye_completed blue.config matches 1.. run scoreboard players operation #.tr.eye_completed blue.config = #.tr.objective_completion blue.config
effect give @e[distance=0.01..128,type=!#blue:shared/no_ai] glowing 6 0 true
playsound entity.phantom.ambient player @a[distance=..50] ~ ~ ~ 2.5 0.5
playsound entity.phantom.ambient player @a[distance=..50] ~ ~ ~ 2.5 2
playsound entity.phantom.ambient player @a[distance=..50] ~ ~ ~ 2.5 1
particle scrape ~ ~1 ~ 0.3 0.3 0.3 80 320 force
particle reverse_portal ~ ~1.5 ~ 0 0 0 5 240
particle glow ~ ~1.5 ~ 2.5 1.5 2.5 0 120
particle glow ~ ~2 ~ 5 3 5 0 180 force
effect give @s darkness 2 0 true
effect give @s invisibility 2 0 true
scoreboard players operation #.link blue.id = @s blue.id
summon marker ~ ~ ~ {Tags:["blue.tr.completion.root","blue.tr.completion.entity","blue.tr.completion.eye"]}
execute as @e[tag=blue.tr.completion.eye,distance=..24,type=marker] unless score @s blue.id matches 1.. run scoreboard players operation @s blue.id = #.link blue.id
schedule function blue:tr/completion/z/loop 1t
function blue:tr/effects/eye/first_reveal