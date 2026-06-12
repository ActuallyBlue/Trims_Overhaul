tag @s add blue.tr.trim.host
execute if score #.tr.ownership_system blue.config matches 1 unless entity @s[tag=blue.tr.host] run return fail
scoreboard players set @s blue.tr.current_trim 4
scoreboard players operation #.temp blue.misc = #.20 blue.misc
scoreboard players set #.20 blue.misc 5
function blue:tr/effects/host/main
scoreboard players operation #.20 blue.misc = #.temp blue.misc