playsound block.end_portal_frame.fill player @a[x=0] ~ ~ ~ 16 0.5
playsound block.end_portal_frame.fill player @a[x=0] ~ ~ ~ 16 0.5
particle dust 0.8 0.2 1 1.6 ~ ~ ~ 5 0.1 5 0 600 force
schedule clear blue:tr/effects/spire/aperture/find
stopsound @a[distance=..500] player block.portal.ambient
forceload remove ~ ~
kill