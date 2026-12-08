execute if score #.temp blue.misc matches 4 run playsound entity.warden.heartbeat player @a[distance=..40] ~ ~ ~ 2 0.9
execute if score #.temp blue.misc matches 4 run return run function blue:tr/completion/z/eye/pulse
execute if score #.temp blue.misc matches 8 run playsound entity.warden.heartbeat player @a[distance=..40] ~ ~ ~ 2 1
execute if score #.temp blue.misc matches 8 run playsound entity.warden.heartbeat player @a[distance=..40] ~ ~ ~ 2 1
execute if score #.temp blue.misc matches 8 run return run function blue:tr/completion/z/eye/pulse
execute unless score #.temp blue.misc matches 11.. run return fail
execute as @a[predicate=blue:shared/id_link,limit=1] run function blue:tr/completion/eye
effect clear @a[predicate=blue:shared/id_link,limit=1] invisibility
kill