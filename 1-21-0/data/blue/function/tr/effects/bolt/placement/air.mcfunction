scoreboard players operation #.link blue.id = @s blue.id
execute if block ~ ~ ~ #replaceable align xyz positioned ~0.5 ~0.5 ~0.5 run return run function blue:tr/effects/bolt/placement/place with storage blue:trims item.Item
execute positioned ~-0.5 ~-0.5 ~-0.5 unless entity @s[dx=0] positioned ~0.5 ~0.5 ~0.5 positioned ^ ^ ^-0.5 run function blue:tr/effects/bolt/placement/air