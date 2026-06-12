execute if score #.20 blue.misc matches 16 run damage @s 2.5 blue:tr/trap by @a[scores={blue.tr.current_trim=16},predicate=blue:shared/death_link,limit=1]
execute unless block ~ ~-0.3 ~ #blue:trims/trap_placeable run effect clear @s mining_fatigue
execute unless block ~ ~-0.3 ~ #blue:trims/trap_placeable run effect clear @s slowness
tp @s[distance=0.1..] ~ ~ ~