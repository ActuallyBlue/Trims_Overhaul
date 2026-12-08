tag @s remove blue.tr.coast.delay
tag @s remove blue.tr.vex.vulnerable
tag @s remove blue.tr.coast.delay_strong
tag @s[tag=blue.tr.eye.scared] remove blue.tr.eye.scared
tag @s[tag=blue.tr.ward_trophy] remove blue.tr.ward_trophy
advancement revoke @s only blue:tr/inv_checks
advancement revoke @s only blue:tr/has_template
advancement revoke @s only blue:tr/ability/vulnerability
execute if entity @s[tag=blue.tr.eye.job] run function blue:tr/effects/eye/fear/job_undo
execute if entity @s[tag=blue.tr.custom_waypoint] run function blue:tr/delayed/locator_bar
execute if score @s blue.tr.debug.offline_revoke matches 1 run function blue:tr/debug/revoke/z/rejoined
execute if score #.tr.wayfinder_completed blue.config matches 1.. run advancement grant @s[advancements={blue:tr/display/wayfinder=false}] only blue:tr/display/wayfinder
execute if score #.tr.silence_completed blue.config matches 1.. run advancement grant @s[advancements={blue:tr/display/silence=false}] only blue:tr/display/silence
execute if score #.tr.shaper_completed blue.config matches 1.. run advancement grant @s[advancements={blue:tr/display/shaper=false}] only blue:tr/display/shaper
execute if score #.tr.raiser_completed blue.config matches 1.. run advancement grant @s[advancements={blue:tr/display/raiser=false}] only blue:tr/display/raiser
execute if score #.tr.sentry_completed blue.config matches 1.. run advancement grant @s[advancements={blue:tr/display/sentry=false}] only blue:tr/display/sentry
execute if score #.tr.spire_completed blue.config matches 1.. run advancement grant @s[advancements={blue:tr/display/spire=false}] only blue:tr/display/spire
execute if score #.tr.coast_completed blue.config matches 1.. run advancement grant @s[advancements={blue:tr/display/coast=false}] only blue:tr/display/coast
execute if score #.tr.snout_completed blue.config matches 1.. run advancement grant @s[advancements={blue:tr/display/snout=false}] only blue:tr/display/snout
execute if score #.tr.ward_completed blue.config matches 1.. run advancement grant @s[advancements={blue:tr/display/ward=false}] only blue:tr/display/ward
execute if score #.tr.dune_completed blue.config matches 1.. run advancement grant @s[advancements={blue:tr/display/dune=false}] only blue:tr/display/dune
execute if score #.tr.wild_completed blue.config matches 1.. run advancement grant @s[advancements={blue:tr/display/wild=false}] only blue:tr/display/wild
execute if score #.tr.tide_completed blue.config matches 1.. run advancement grant @s[advancements={blue:tr/display/tide=false}] only blue:tr/display/tide
execute if score #.tr.host_completed blue.config matches 1.. run advancement grant @s[advancements={blue:tr/display/host=false}] only blue:tr/display/host
execute if score #.tr.bolt_completed blue.config matches 1.. run advancement grant @s[advancements={blue:tr/display/bolt=false}] only blue:tr/display/bolt
execute if score #.tr.flow_completed blue.config matches 1.. run advancement grant @s[advancements={blue:tr/display/flow=false}] only blue:tr/display/flow
execute if score #.tr.eye_completed blue.config matches 1.. run advancement grant @s[advancements={blue:tr/display/eye=false}] only blue:tr/display/eye
execute if score #.tr.rib_completed blue.config matches 1.. run advancement grant @s[advancements={blue:tr/display/rib=false}] only blue:tr/display/rib
execute if score #.tr.vex_completed blue.config matches 1.. run advancement grant @s[advancements={blue:tr/display/vex=false}] only blue:tr/display/vex
execute if score #.tr.wayfinder_completed blue.config matches 0 run advancement revoke @s[advancements={blue:tr/display/wayfinder=true}] only blue:tr/display/wayfinder
execute if score #.tr.silence_completed blue.config matches 0 run advancement revoke @s[advancements={blue:tr/display/silence=true}] only blue:tr/display/silence
execute if score #.tr.shaper_completed blue.config matches 0 run advancement revoke @s[advancements={blue:tr/display/shaper=true}] only blue:tr/display/shaper
execute if score #.tr.raiser_completed blue.config matches 0 run advancement revoke @s[advancements={blue:tr/display/raiser=true}] only blue:tr/display/raiser
execute if score #.tr.sentry_completed blue.config matches 0 run advancement revoke @s[advancements={blue:tr/display/sentry=true}] only blue:tr/display/sentry
execute if score #.tr.spire_completed blue.config matches 0 run advancement revoke @s[advancements={blue:tr/display/spire=true}] only blue:tr/display/spire
execute if score #.tr.coast_completed blue.config matches 0 run advancement revoke @s[advancements={blue:tr/display/coast=true}] only blue:tr/display/coast
execute if score #.tr.snout_completed blue.config matches 0 run advancement revoke @s[advancements={blue:tr/display/snout=true}] only blue:tr/display/snout
execute if score #.tr.ward_completed blue.config matches 0 run advancement revoke @s[advancements={blue:tr/display/ward=true}] only blue:tr/display/ward
execute if score #.tr.dune_completed blue.config matches 0 run advancement revoke @s[advancements={blue:tr/display/dune=true}] only blue:tr/display/dune
execute if score #.tr.wild_completed blue.config matches 0 run advancement revoke @s[advancements={blue:tr/display/wild=true}] only blue:tr/display/wild
execute if score #.tr.tide_completed blue.config matches 0 run advancement revoke @s[advancements={blue:tr/display/tide=true}] only blue:tr/display/tide
execute if score #.tr.host_completed blue.config matches 0 run advancement revoke @s[advancements={blue:tr/display/host=true}] only blue:tr/display/host
execute if score #.tr.bolt_completed blue.config matches 0 run advancement revoke @s[advancements={blue:tr/display/bolt=true}] only blue:tr/display/bolt
execute if score #.tr.flow_completed blue.config matches 0 run advancement revoke @s[advancements={blue:tr/display/flow=true}] only blue:tr/display/flow
execute if score #.tr.eye_completed blue.config matches 0 run advancement revoke @s[advancements={blue:tr/display/eye=true}] only blue:tr/display/eye
execute if score #.tr.rib_completed blue.config matches 0 run advancement revoke @s[advancements={blue:tr/display/rib=true}] only blue:tr/display/rib
execute if score #.tr.vex_completed blue.config matches 0 run advancement revoke @s[advancements={blue:tr/display/vex=true}] only blue:tr/display/vex