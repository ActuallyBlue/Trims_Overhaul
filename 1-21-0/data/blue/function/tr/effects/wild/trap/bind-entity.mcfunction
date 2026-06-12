particle falling_spore_blossom ~ ~0.9 ~ 0.2 0.5 0.2 0 2
scoreboard players operation #.link blue.id = @s blue.id
scoreboard players operation #.death_link blue.id = @s blue.tr.died
execute as @a[predicate=blue:shared/id_link,limit=1] run function blue:tr/effects/wild/trap/bind-player
execute unless block ~ ~-0.3 ~ #blue:trims/trap_placeable run return run function blue:tr/effects/wild/trap/broken
schedule function blue:tr/effects/wild/trap/bind-loop 1t
scoreboard players add @s blue.misc 1
kill @s[scores={blue.misc=179..}]