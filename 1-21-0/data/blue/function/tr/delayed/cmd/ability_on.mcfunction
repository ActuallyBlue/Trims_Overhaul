scoreboard players reset #.temp Trims_Menu.BLUE
execute if entity @s[tag=blue.tr.abilities_locked] run playsound block.chest.locked player @s ~ ~ ~ 1 1.6
execute if entity @s[tag=blue.tr.abilities_locked] run return run title @s actionbar {"translate":"blue.tr.abilities_locked","fallback":"Your abilities were locked by a server administrator","color":"gray"}
execute unless score #.tr.no_toggle_vfx blue.config matches 1 run particle wax_on ~ ~1 ~ 0.3 0.5 0.3 3 12
execute unless score #.tr.no_toggle_vfx blue.config matches 1 run playsound block.amethyst_block.resonate player @a[distance=..20] ~ ~ ~ 0.5 1.5
execute unless score #.tr.no_toggle_vfx blue.config matches 1 run tellraw @s [{"translate":"blue.tr.trim_abilities","fallback":"Trim Abilities","color":"gray","click_event":{"action":"run_command","command":"/trigger Trims_Menu.BLUE set 2"},"hover_event":{"action":"show_text","value":{"translate":"blue.tr.menu.ability_hover","fallback":"Toggle Own Trim Effects","color":"gray"}},"clickEvent":{"action":"run_command","value":"/trigger Trims_Menu.BLUE set 2"},"hoverEvent":{"action":"show_text","contents":{"translate":"blue.tr.menu.ability_hover","fallback":"Toggle Own Trim Effects","color":"gray"}}},{"text":": ","color":"dark_gray"},{"translate":"options.off","color":"dark_red"}]
tag @s remove blue.trim_disabled
execute if score @s blue.tr.current_trim matches 4 run scoreboard players operation #.temp1 blue.misc = #.20 blue.misc
execute if score @s blue.tr.current_trim matches 4 run scoreboard players set #.20 blue.misc 5
execute if score @s blue.tr.current_trim matches 4 run function blue:tr/effects/host/main
execute if score @s blue.tr.current_trim matches 4 run scoreboard players operation #.20 blue.misc = #.temp1 blue.misc
execute if score @s blue.tr.current_trim matches 5 run function blue:tr/effects/raiser/proficiency
execute if score @s blue.tr.current_trim matches 14 run scoreboard players operation @s blue.tr.secondary_data = @s blue.health
execute if score @s blue.tr.current_trim matches 17 run function blue:tr/inv/equip/bolt
execute if score @s blue.tr.current_trim matches 18 run function blue:tr/inv/equip/flow