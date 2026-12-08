advancement revoke @s only blue:tr/quests/rib req
execute if score #.tr.rib_completed blue.config matches 2 if entity @s[tag=!blue.tr.rib] run return 0
execute if score #.tr.rib_completed blue.config matches 3 if entity @s[tag=blue.tr.rib] run return 0
execute if score #.tr.require_unlock blue.config matches 1 if entity @s[advancements={blue:tr/tags={unlocked_rib=false}}] run return 0
execute if score #.tr.limit_owned_trims blue.config matches 1.. if entity @s[advancements={blue:tr/tags={trim_limit=true}}] run return 0
tag @s add blue.tr.temp
scoreboard players set #.temp blue.misc 100
execute as @e[nbt={HurtTime:10s},type=wither,sort=nearest,limit=1] at @s run function blue:tr/quests/rib_target
execute if score #.temp blue.misc matches ..0 at b163102f-0-64-0-1 run function blue:tr/completion/z/rib/start
kill b163102f-0-64-0-1
tag @s remove blue.tr.temp