execute if data storage blue:trims compass{id:"minecraft:compass"} run particle firework
execute if data storage blue:trims compass{id:"minecraft:compass"} run particle crit ^ ^ ^0.75
execute if data storage blue:trims compass{id:"minecraft:compass"} run particle crit ^ ^ ^-0.75 0 0 0 0 1 force
execute if data storage blue:trims compass{id:"minecraft:compass"} run return 0
particle enchanted_hit ^ ^ ^-0.75 0 0 0 0 1 force
particle enchanted_hit ^ ^ ^0.75
particle sculk_soul