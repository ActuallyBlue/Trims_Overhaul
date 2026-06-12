tag @s add blue.tr.shaper
advancement grant @a only blue:tr/display/shaper
scoreboard players set @s blue.tr.explosions_survived 0
execute if score #.tr.objective_completion blue.config matches 1 run scoreboard players set #.tr.shaper_completed blue.config 1
advancement revoke @s only blue:tr/quests/shaper_kill
data modify storage blue:trims logs.append.trim set value {"translate":"Shaper","color":"#8F8F8F"}
function blue:tr/completion/z/setup
data modify storage blue:trims shaper.owner.text set from storage blue:shared player_name
data modify storage blue:trims shaper.owner.color set value "#8F8F8F"
execute if score #.tr.objective_announcements blue.config matches 1 run tellraw @a [{"text":"- ","color":"dark_gray"},{"selector":"@s","color":"#8F8F8F"}," ",{"translate":"blue.tr.announce_completion","fallback":"has completed the objective for","color":"gray"}," ",{"translate":"Shaper","color":"#8F8F8F"}]
scoreboard players set #.temp blue.misc 8
function blue:tr/delayed/cmd/trim_messages
scoreboard players set #.template_loot blue.misc 4
loot spawn ~ ~0.5 ~ loot blue:tr/shaper
scoreboard players set #.template_loot blue.misc 1
playsound entity.tnt.primed player @a[distance=..20] ~ ~ ~ 2.5 1.4
playsound item.flintandsteel.use player @a ~ ~ ~ 0.6 0.5
playsound block.lava.pop player @a ~ ~ ~ 1 0.5
execute store result score @s blue.tr.schedule_context run schedule function blue:tr/completion/z/boom 15t append
particle smoke ~ ~1 ~ 0.3 0.2 0.3 0.1 80
particle lava ~ ~1 ~ 0.3 0.2 0.3 0 8