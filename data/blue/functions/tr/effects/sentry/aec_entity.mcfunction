schedule function blue:tr/effects/sentry/aec_loop 1t
scoreboard players operation #.link blue.id = @s blue.id
execute at @a[scores={blue.tr.current_trim=7},predicate=blue:shared/id_link,limit=1] run tp ~ ~0.5 ~