tag @s remove blue.tr.coast.delay
tag @s remove blue.tr.vex.vulnerable
tag @s remove blue.tr.coast.delay_strong
advancement revoke @s only blue:tr/inv_checks
advancement revoke @s only blue:tr/has_template
advancement revoke @s only blue:tr/ability/vulnerability
execute if entity @s[tag=blue.tr.eye.job] run function blue:tr/effects/eye/fear/job_undo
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
execute if score #.tr.eye_completed blue.config matches 0 run advancement revoke @s[advancements={blue:tr/display/eye=true}] only blue:tr/display/eye
execute if score #.tr.rib_completed blue.config matches 0 run advancement revoke @s[advancements={blue:tr/display/rib=true}] only blue:tr/display/rib
execute if score #.tr.vex_completed blue.config matches 0 run advancement revoke @s[advancements={blue:tr/display/vex=true}] only blue:tr/display/vex
execute if entity @s[tag=!blue.tr.wayfinder,tag=!blue.tr.silence,tag=!blue.tr.shaper,tag=!blue.tr.raiser,tag=!blue.tr.sentry,tag=!blue.tr.spire,tag=!blue.tr.coast,tag=!blue.tr.snout,tag=!blue.tr.ward,tag=!blue.tr.dune,tag=!blue.tr.wild,tag=!blue.tr.tide,tag=!blue.tr.host,tag=!blue.tr.eye,tag=!blue.tr.rib,tag=!blue.tr.vex] run return 0
execute if score #.wayfinder_stored blue.misc matches 1.. if entity @s[tag=blue.tr.wayfinder] run function blue:tr/delayed/return/wayfinder
execute if score #.silence_stored blue.misc matches 1.. if entity @s[tag=blue.tr.silence] run function blue:tr/delayed/return/silence
execute if score #.shaper_stored blue.misc matches 1.. if entity @s[tag=blue.tr.shaper] run function blue:tr/delayed/return/shaper
execute if score #.raiser_stored blue.misc matches 1.. if entity @s[tag=blue.tr.raiser] run function blue:tr/delayed/return/raiser
execute if score #.sentry_stored blue.misc matches 1.. if entity @s[tag=blue.tr.sentry] run function blue:tr/delayed/return/sentry
execute if score #.spire_stored blue.misc matches 1.. if entity @s[tag=blue.tr.spire] run function blue:tr/delayed/return/spire
execute if score #.coast_stored blue.misc matches 1.. if entity @s[tag=blue.tr.coast] run function blue:tr/delayed/return/coast
execute if score #.snout_stored blue.misc matches 1.. if entity @s[tag=blue.tr.snout] run function blue:tr/delayed/return/snout
execute if score #.ward_stored blue.misc matches 1.. if entity @s[tag=blue.tr.ward] run function blue:tr/delayed/return/ward
execute if score #.dune_stored blue.misc matches 1.. if entity @s[tag=blue.tr.dune] run function blue:tr/delayed/return/dune
execute if score #.wild_stored blue.misc matches 1.. if entity @s[tag=blue.tr.wild] run function blue:tr/delayed/return/wild
execute if score #.tide_stored blue.misc matches 1.. if entity @s[tag=blue.tr.tide] run function blue:tr/delayed/return/tide
execute if score #.host_stored blue.misc matches 1.. if entity @s[tag=blue.tr.host] run function blue:tr/delayed/return/host
execute if score #.eye_stored blue.misc matches 1.. if entity @s[tag=blue.tr.eye] run function blue:tr/delayed/return/eye
execute if score #.rib_stored blue.misc matches 1.. if entity @s[tag=blue.tr.rib] run function blue:tr/delayed/return/rib
execute if score #.vex_stored blue.misc matches 1.. if entity @s[tag=blue.tr.vex] run function blue:tr/delayed/return/vex