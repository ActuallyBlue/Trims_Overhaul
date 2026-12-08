execute store result score #.temp blue.misc if items entity @s armor.* *[trim~{material:copper}]
execute if predicate blue:shared/in_trial_chambers run scoreboard players add #.temp blue.misc 4
attribute @s player.block_break_speed modifier remove blue:tr.trim
execute store result score #.temp0 blue.misc if items entity @s armor.* #blue:tr/all_copper
scoreboard players operation #.temp blue.misc += #.temp0 blue.misc
execute store result score #.temp0 blue.misc if items entity @s weapon.* #blue:tr/all_copper
scoreboard players operation #.temp blue.misc += #.temp0 blue.misc
execute unless score #.temp blue.misc matches 1.. run return fail
execute store result storage blue:trims temp.float float 0.1 run scoreboard players get #.temp blue.misc
function blue:tr/effects/bolt/charge_macro with storage blue:trims temp