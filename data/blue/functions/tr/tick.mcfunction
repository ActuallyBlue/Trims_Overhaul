execute if score #.tr.ability_shortcuts blue.config matches 1..2 as @a[scores={Trims_Menu.BLUE=1..}] at @s run function blue:tr/delayed/cmd/trigger
execute as @a[scores={blue.tr.current_trim=13..18},tag=!blue.trim_disabled,gamemode=!spectator] at @s run function blue:tr/effects/third
execute as @a[scores={blue.tr.current_trim=7..12},tag=!blue.trim_disabled,gamemode=!spectator] at @s run function blue:tr/effects/second
execute as @a[scores={blue.tr.current_trim=1..6},tag=!blue.trim_disabled,gamemode=!spectator] at @s run function blue:tr/effects/first
execute if score #.tr.entity_exists blue.misc matches 1 as @e[tag=blue.tr.entity] run function blue:tr/effects/entity
execute as @e[tag=!blue.tr.checked,type=item] run function blue:tr/inv/item/check
execute if score #.20 blue.misc matches 20.. run scoreboard players set #.20 blue.misc 0
scoreboard players add #.20 blue.misc 1
scoreboard players add #.60 blue.misc 1