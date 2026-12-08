function blue:tr/effects/flash {args:" ~ ~0.5 ~"}
particle white_smoke ~ ~0.5 ~ 0.4 0.4 0.4 0.1 120
playsound block.chain.break player @a[distance=..40] ~ ~ ~ 2 0.6
playsound entity.iron_golem.damage player @a[distance=..40] ~ ~ ~ 2 1.2
particle item{item:vex_armor_trim_smithing_template} ~ ~0.5 ~ 0.4 0.55 0.4 0.15 64
kill @e[tag=blue.tr.completion.vex.sword,predicate=blue:shared/id_link,type=item_display,limit=3]
data merge entity @s {start_interpolation:0,transformation:{scale:[3,3,3]}}
tp @s ~ ~1 ~