tp @s ~ ~ ~ ~6 ~
execute if score #.temp blue.misc matches 2 run return run data merge entity @s {start_interpolation:0,transformation:{scale:[2.5f,2.5f,2.5f],translation:[0,1,0]}}
execute if score #.temp blue.misc matches 8 run playsound item.trident.riptide_3 player @a[distance=..40] ~ ~ ~ 2 0.7
execute if score #.temp blue.misc matches 8 run playsound item.trident.return player @a[distance=..40] ~ ~ ~ 2 0.9
execute if score #.temp blue.misc matches 8 positioned ~ ~4.5 ~ run return run function blue:tr/completion/z/tide/wave
execute if score #.temp blue.misc matches 12 positioned ~ ~3 ~ run return run function blue:tr/completion/z/tide/wave
execute if score #.temp blue.misc matches 16 positioned ~ ~1.5 ~ run return run function blue:tr/completion/z/tide/wave
execute if score #.temp blue.misc matches 20 run return run function blue:tr/completion/z/tide/wave
execute if score #.temp blue.misc matches 24 positioned ~ ~-1.5 ~ run return run function blue:tr/completion/z/tide/wave
execute if score #.temp blue.misc matches 28 positioned ~ ~-3 ~ run function blue:tr/completion/z/tide/wave
execute if score #.temp blue.misc matches 28 run playsound block.conduit.deactivate player @a[distance=..40] ~ ~ ~ 2 0.8
execute if score #.temp blue.misc matches 28 run return run data merge entity @s {start_interpolation:0,transformation:{translation:[0,-2,0],scale:[-1,-1,-1]}}
execute if score #.temp blue.misc matches 32 positioned ~ ~-4.5 ~ run function blue:tr/completion/z/tide/wave
execute unless score #.temp blue.misc matches 40.. run return fail
execute as @a[predicate=blue:shared/id_link,limit=1] at @s run function blue:tr/completion/z/tide/end
playsound block.conduit.activate master @a[distance=..40] ~ ~ ~ 2 1.6
kill