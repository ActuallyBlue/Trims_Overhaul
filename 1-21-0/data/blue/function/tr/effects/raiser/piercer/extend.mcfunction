playsound block.amethyst_block.break player @a[distance=..20] ~ ~ ~ 1 0.7
playsound block.amethyst_block.break player @a[distance=..20] ~ ~ ~ 1 0.7
playsound entity.generic.explode player @a[distance=..20] ~ ~ ~ 0.9 0.9
particle glow ~ ~1 ~ 0.3 0.5 0.3 1 32
function blue:tr/effects/flash {args:" ~ ~1 ~ 0.1 0.1 0.1 0 3"}
effect give @s speed 2 6 true
effect clear @s slowness
xp add @s 100 points