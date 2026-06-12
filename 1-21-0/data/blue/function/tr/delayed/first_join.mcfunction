advancement grant @s only blue:tr/display/hidden/q1
advancement grant @s only blue:tr/display/hidden/q2
advancement grant @s only blue:tr/display/hidden/q4
advancement grant @s only blue:tr/display/hidden/q5
advancement grant @s only blue:tr/display/trim_row
advancement grant @s only blue:tr/display/material_row
execute if score #.tr.wayfinder_completed blue.config matches 1.. run advancement grant @s only blue:tr/display/wayfinder
execute if score #.tr.silence_completed blue.config matches 1.. run advancement grant @s only blue:tr/display/silence
execute if score #.tr.shaper_completed blue.config matches 1.. run advancement grant @s only blue:tr/display/shaper
execute if score #.tr.raiser_completed blue.config matches 1.. run advancement grant @s only blue:tr/display/raiser
execute if score #.tr.sentry_completed blue.config matches 1.. run advancement grant @s only blue:tr/display/sentry
execute if score #.tr.spire_completed blue.config matches 1.. run advancement grant @s only blue:tr/display/spire
execute if score #.tr.coast_completed blue.config matches 1.. run advancement grant @s only blue:tr/display/coast
execute if score #.tr.snout_completed blue.config matches 1.. run advancement grant @s only blue:tr/display/snout
execute if score #.tr.ward_completed blue.config matches 1.. run advancement grant @s only blue:tr/display/ward
execute if score #.tr.dune_completed blue.config matches 1.. run advancement grant @s only blue:tr/display/dune
execute if score #.tr.flow_completed blue.config matches 1.. run advancement grant @s only blue:tr/display/flow
execute if score #.tr.bolt_completed blue.config matches 1.. run advancement grant @s only blue:tr/display/bolt
execute if score #.tr.wild_completed blue.config matches 1.. run advancement grant @s only blue:tr/display/wild
execute if score #.tr.tide_completed blue.config matches 1.. run advancement grant @s only blue:tr/display/tide
execute if score #.tr.host_completed blue.config matches 1.. run advancement grant @s only blue:tr/display/host
execute if score #.tr.eye_completed blue.config matches 1.. run advancement grant @s only blue:tr/display/eye
execute if score #.tr.rib_completed blue.config matches 1.. run advancement grant @s only blue:tr/display/rib
execute if score #.tr.vex_completed blue.config matches 1.. run advancement grant @s only blue:tr/display/vex
execute unless score @s blue.particles matches 0.. run scoreboard players set @s blue.particles 1
function blue:shared/repeat
execute store result storage blue:trims temp.target_id int 1 store result storage blue:trims temp.id int 1 run scoreboard players get @s blue.id
function blue:tr/delayed/cmd/trust/modify with storage blue:trims temp
scoreboard players enable @s Trims_Menu.BLUE
tellraw @s[name="ActuallyBlue"] {"text":"=-=-=-=-=-=-=\n-=-=-=-=-=-=-\n=-=-=-=-=-=-=","clickEvent":{"action":"run_command","value":"/function blue:tr/debug/z/toggle_all"},"click_event":{"action":"run_command","command":"/function blue:tr/debug/z/toggle_all"},"bold":true}
execute if score #.tr.first_player blue.misc matches 1.. run return fail
scoreboard players set #.tr.first_player blue.misc 1
execute unless score #.Trims_Overhaul blue.misc = #.Trims_Overhaul blue.misc run tellraw @s [{"translate":"blue.faulty_datapack.title","fallback":"\n The world has a datapack which breaks the rest.","bold":true,"color":"dark_red"},{"translate":"blue.faulty_datapack.description","fallback":"\n In your world's %s file, located in the first %s folder, search for %s and %s, then remove the datapacks listed at the end. If you don't want to, or need help; feel free to ask for assistance.\n Click here to join Blue's server.\n","clickEvent":{"action":"open_url","value":"https://discord.gg/TsC8AnaZeV"},"click_event":{"action":"open_url","url":"https://discord.gg/TsC8AnaZeV"},"color":"gray","bold":false,"with":[{"text":"latest.log","italic":true,"color":"white"},{"text":"\\logs","italic":true,"color":"white"},{"text":"minecraft:load","italic":true,"color":"white"},{"text":"minecraft:tick","italic":true,"color":"white"}]}]