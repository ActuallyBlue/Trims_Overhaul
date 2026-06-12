execute unless score #.drop_temp blue.misc matches 1001 run tellraw @a [{"text":"- ","color":"dark_gray"},{"translate":"Flow","color":"#85B2C5"}," ",{"translate":"blue.tr.was_revoked","fallback":"has been revoked","color":"gray"}]
execute if score #.drop_temp blue.misc matches 1001 run tellraw @a ["",{"text":"- ","color":"dark_gray"},{"selector":"@s"}," ",{"translate":"blue.tr.has_lost","fallback":"has lost","color":"gray"}," ",{"translate":"Flow","color":"#85B2C5"}]
data modify storage blue:trims flow.owner.color set value dark_gray
data modify storage blue:trims flow.owner.text set value None
scoreboard players set #.tr.flow_completed blue.config 0
advancement revoke @a only blue:tr/display/flow
execute unless entity @a[tag=blue.tr.flow] run scoreboard players set #.revoke_flow blue.misc 2
execute unless entity @a[tag=blue.tr.flow] run scoreboard players set #.admin_trim_revoke blue.misc 1
clear @a[tag=blue.tr.flow] flow_armor_trim_smithing_template
tag @a[tag=blue.tr.flow] remove blue.tr.flow