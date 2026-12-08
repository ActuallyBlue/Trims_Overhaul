particle glow ~ ~1 ~ 0 0.4 0 0.1 2 force
particle glow ~ ~1 ~ 0 0.4 0 0.1 2 force @a[scores={blue.tr.current_trim=3,blue.particles=2..}]
execute if score #.temp blue.misc matches 1 run return run playsound entity.ghast.hurt player @s ~ ~ ~ 3 1
execute if score #.temp blue.misc matches 2..4 run return run playsound entity.player.attack.crit player @s ^ ^ ^2 1.5 1
execute if score #.temp blue.misc matches 5..8 run return run playsound entity.tnt.primed hostile @s ^1 ^ ^-4 1.5 1
execute if score #.temp blue.misc matches 9..12 run return run playsound entity.creeper.primed hostile @s ^-1 ^ ^-3 1.5 1
execute if score #.temp blue.misc matches 13..16 run return run playsound ambient.cave player @s ~ ~ ~ 1.5 1
execute if score #.temp blue.misc matches 20..30 run effect give @s glowing 3 0 true
execute if score #.temp blue.misc matches 17..20 run return run playsound ambient.underwater.loop.additions player @s ~ ~ ~ 2 1
execute if score #.temp blue.misc matches 21..24 run return run playsound entity.player.big_fall player @s ^2 ^3 ^-7 1.5 1
execute if score #.temp blue.misc matches 25..28 run return run function blue:tr/effects/eye/fear/blocks
execute if score #.temp blue.misc matches 29..32 run return run function blue:tr/effects/eye/fear/float_weak
execute if score #.temp blue.misc matches 33..35 run return run tp @s[tag=!global.no_rotate] ~ ~ ~ ~30 ~
execute if score #.temp blue.misc matches 36..38 run return run tp @s[tag=!global.no_rotate] ~ ~ ~ ~ ~20
execute if score #.temp blue.misc matches 39..41 run return run effect give @s darkness 5 0
execute if score #.temp blue.misc matches 42..44 run effect give @s blindness 4 0