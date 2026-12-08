scoreboard players set @s blue.misc -40
playsound entity.firework_rocket.twinkle player @a[distance=..20] ~ ~ ~ 1 0.9
function blue:tr/effects/flash {args:" ~ ~1 ~ 0.1 0.1 0.1 0 3"}
particle trial_spawner_detection ~ ~-0.4 ~ 0.5 0.3 0.5 0 32
particle wax_off ~ ~ ~ 0 0 0 10 16
tag @s add blue.tr.bolt.electrified
scoreboard players operation #.link blue.id = @s blue.id
execute as @a[scores={blue.tr.current_trim=17},advancements={blue:tr/tags={bolt_trophy=false}},predicate=blue:shared/id_link] at @s run function blue:tr/effects/give_trophy
execute as @a[distance=..24] run function blue:tr/delayed/cmd/trust/define/player
execute as @a[distance=..14,tag=!blue.tr.trusted_player] at @s run tp @s ~ ~ ~ facing entity @e[distance=..32,sort=random,limit=1]
execute as @a[distance=..14,tag=!blue.tr.trusted_player] at @s run function blue:tr/effects/bolt/zap
tag @a[tag=blue.tr.trusted_player,distance=..24] remove blue.tr.trusted_player