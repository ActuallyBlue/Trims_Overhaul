tag @s add blue.tr.checked
execute unless items entity @s contents *[trim] unless items entity @s contents #blue:tr/templates run return fail
execute if score #.tr.death_untrim blue.config matches 1 if items entity @s contents *[trim] if score #.tr.ownership_system blue.config matches 1 run return run function blue:tr/inv/untrim/item
execute if score #.player blue.tr.died matches 1.. unless score #.drop_temp blue.misc >= #.tr.death_transfer_amount blue.config run return run function blue:tr/inv/died/swap
execute if entity @s[tag=blue.tr.extra] run return fail
data modify entity @s {} merge from storage blue:trims merge.return_item
execute unless items entity @s contents #blue:tr/templates run scoreboard players operation @s blue.id = #.death_link blue.id
execute unless items entity @s contents #blue:tr/templates in overworld run return run tp 200600 1 200600
execute if items entity @s contents *[count=1] run scoreboard players set #.template_temp blue.misc 1
execute if items entity @s contents *[count=2] run scoreboard players set #.template_temp blue.misc 2
execute if items entity @s contents *[count=3] run scoreboard players set #.template_temp blue.misc 3
execute if items entity @s contents *[count={min:4}] run scoreboard players set #.template_temp blue.misc 4
execute if items entity @s contents wayfinder_armor_trim_smithing_template run scoreboard players operation #.wayfinder_stored blue.misc += #.template_temp blue.misc
execute if items entity @s contents silence_armor_trim_smithing_template run scoreboard players operation #.silence_stored blue.misc += #.template_temp blue.misc
execute if items entity @s contents shaper_armor_trim_smithing_template run scoreboard players operation #.shaper_stored blue.misc += #.template_temp blue.misc
execute if items entity @s contents raiser_armor_trim_smithing_template run scoreboard players operation #.raiser_stored blue.misc += #.template_temp blue.misc
execute if items entity @s contents sentry_armor_trim_smithing_template run scoreboard players operation #.sentry_stored blue.misc += #.template_temp blue.misc
execute if items entity @s contents spire_armor_trim_smithing_template run scoreboard players operation #.spire_stored blue.misc += #.template_temp blue.misc
execute if items entity @s contents coast_armor_trim_smithing_template run scoreboard players operation #.coast_stored blue.misc += #.template_temp blue.misc
execute if items entity @s contents snout_armor_trim_smithing_template run scoreboard players operation #.snout_stored blue.misc += #.template_temp blue.misc
execute if items entity @s contents flow_armor_trim_smithing_template run scoreboard players operation #.flow_stored blue.misc += #.template_temp blue.misc
execute if items entity @s contents bolt_armor_trim_smithing_template run scoreboard players operation #.bolt_stored blue.misc += #.template_temp blue.misc
execute if items entity @s contents ward_armor_trim_smithing_template run scoreboard players operation #.ward_stored blue.misc += #.template_temp blue.misc
execute if items entity @s contents dune_armor_trim_smithing_template run scoreboard players operation #.dune_stored blue.misc += #.template_temp blue.misc
execute if items entity @s contents wild_armor_trim_smithing_template run scoreboard players operation #.wild_stored blue.misc += #.template_temp blue.misc
execute if items entity @s contents tide_armor_trim_smithing_template run scoreboard players operation #.tide_stored blue.misc += #.template_temp blue.misc
execute if items entity @s contents host_armor_trim_smithing_template run scoreboard players operation #.host_stored blue.misc += #.template_temp blue.misc
execute if items entity @s contents eye_armor_trim_smithing_template run scoreboard players operation #.eye_stored blue.misc += #.template_temp blue.misc
execute if items entity @s contents rib_armor_trim_smithing_template run scoreboard players operation #.rib_stored blue.misc += #.template_temp blue.misc
execute if items entity @s contents vex_armor_trim_smithing_template run scoreboard players operation #.vex_stored blue.misc += #.template_temp blue.misc
kill