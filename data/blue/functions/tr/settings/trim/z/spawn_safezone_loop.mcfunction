scoreboard players operation #.temp1 blue.misc = #.tr.no_toggle_vfx blue.config
scoreboard players set #.tr.no_toggle_vfx blue.config 1
execute as @a[distance=..64,tag=!blue.trim_disabled] at @s run function blue:tr/delayed/cmd/ability_off
execute as @a[distance=64.001..96,tag=blue.trim_disabled,tag=!blue.tr.abilities_locked] at @s run function blue:tr/delayed/cmd/ability_on
execute in the_nether as @a[distance=64.001..96,tag=blue.trim_disabled,tag=!blue.tr.abilities_locked] at @s run function blue:tr/delayed/cmd/ability_on
scoreboard players operation #.tr.no_toggle_vfx blue.config = #.temp1 blue.misc
schedule function blue:tr/settings/trim/z/spawn_safezone_loop 2t