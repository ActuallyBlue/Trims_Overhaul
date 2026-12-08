item replace entity @s contents with air
particle item{item:bell} ~ ~ ~ 1 2 1 0.3 128 force
particle item{item:bell} ~ ~ ~ 0.5 1 0.5 0.15 64 force
playsound block.bell.use player @a[distance=..60] ~ ~ ~ 3 0.5
function blue:tr/completion/z/sentry/wave