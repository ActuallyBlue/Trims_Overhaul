advancement revoke @s only blue:tr/died req
advancement revoke @s only blue:tr/quests/raiser
execute if entity @s[advancements={blue:tr/quests/silence_down=true}] run function blue:tr/quests/silence_reset
scoreboard players operation #.death_link blue.id = @s blue.id
kill @e[tag=blue.tr.gamble.freeze,predicate=blue:shared/death_link,type=area_effect_cloud,distance=..8]
kill @e[tag=blue.tr.wild.bind-entity,predicate=blue:shared/death_link,type=marker,distance=..8]
execute if entity @s[tag=blue.tr.shaper.falling] run function blue:tr/effects/shaper/fall
tag @s add blue.tr.respawn
scoreboard players add #.tr.respawning blue.misc 1
scoreboard players add #.18s blue.misc 3
schedule function blue:tr/inv/died/loop 1t
stopsound @s master item.elytra.flying
scoreboard players reset @s blue.tr.fear
scoreboard players reset @s blue.tr.died
scoreboard players set @s blue.tr.combat -5
scoreboard players reset #.player blue.tr.died
execute unless score #.tr.ownership_system blue.config matches 1 if score #.tr.template_clearing blue.config matches 1.. as @e[distance=..3,tag=!blue.tr.checked,type=item] run function blue:tr/inv/died/check_keep
execute unless score #.tr.ownership_system blue.config matches 1 run return run advancement grant @s only blue:tr/inv_checks
execute if score #.tr.limit_owned_trims blue.config matches 1 store success score #.player blue.tr.died if score #.tr.death_transfer_amount blue.config matches 1.. on attacker run tag @s[type=player,advancements={blue:tr/blacklist=false,blue:tr/tags={trim_limit=false}},tag=!blue.tr.respawn] add blue.tr.killer
execute unless score #.tr.limit_owned_trims blue.config matches 1 store success score #.player blue.tr.died if score #.tr.death_transfer_amount blue.config matches 1.. on attacker run tag @s[type=player,advancements={blue:tr/blacklist=false},tag=!blue.tr.respawn] add blue.tr.killer
execute if score #.player blue.tr.died matches 1 store result storage blue:shared player_id int 1 run scoreboard players get @a[tag=blue.tr.killer,limit=1] blue.id
execute if score #.player blue.tr.died matches 1 run function blue:shared/get_uuid with storage blue:shared
execute if score #.player blue.tr.died matches 1 run data modify storage blue:trims merge.item_data.Owner set from storage blue:shared UUID
execute store result storage blue:shared player_id int 1 run scoreboard players get #.death_link blue.id
scoreboard players set #.drop_temp blue.misc 0
execute if score #.tr.death_transfer_amount blue.config matches 1000 if score @s blue.tr.current_trim matches 1.. run function blue:tr/inv/died/hardcore
data remove storage blue:trims fake_inv
execute as @e[distance=..3,tag=!blue.tr.checked,type=item] run function blue:tr/inv/died/check_keep
execute if score #.tr.death_untrim blue.config matches 1 as @e[distance=..3,tag=blue.tr.untrim_item,tag=!blue.tr.checked,type=item] run function blue:tr/inv/died/check_keep
advancement grant @s only blue:tr/inv_checks
execute unless score #.player blue.tr.died matches 1 run return 0
execute if entity @s[tag=blue.tr.wayfinder] if entity @a[tag=blue.tr.killer,tag=!blue.tr.wayfinder,advancements={blue:tr/blacklist={wayfinder=false}},limit=1] run function blue:tr/inv/died/macro {trim:wayfinder,translate:"Wayfinder","color":"#F1FFC8"}
execute if entity @s[tag=blue.tr.silence] if entity @a[tag=blue.tr.killer,tag=!blue.tr.silence,advancements={blue:tr/blacklist={silence=false}},limit=1] run function blue:tr/inv/died/macro {trim:silence,translate:"Silence","color":"#3842Cf"}
execute if entity @s[tag=blue.tr.raiser] if entity @a[tag=blue.tr.killer,tag=!blue.tr.raiser,advancements={blue:tr/blacklist={raiser=false}},limit=1] run function blue:tr/inv/died/macro {trim:raiser,translate:"Raiser","color":"#95B623"}
execute if entity @s[tag=blue.tr.shaper] if entity @a[tag=blue.tr.killer,tag=!blue.tr.shaper,advancements={blue:tr/blacklist={shaper=false}},limit=1] run function blue:tr/inv/died/macro {trim:shaper,translate:"Shaper","color":"#8F8F8F"}
execute if entity @s[tag=blue.tr.sentry] if entity @a[tag=blue.tr.killer,tag=!blue.tr.sentry,advancements={blue:tr/blacklist={sentry=false}},limit=1] run function blue:tr/inv/died/macro {trim:sentry,translate:"Sentry","color":"#4B885B"}
execute if entity @s[tag=blue.tr.spire] if entity @a[tag=blue.tr.killer,tag=!blue.tr.spire,advancements={blue:tr/blacklist={spire=false}},limit=1] run function blue:tr/inv/died/macro {trim:spire,translate:"Spire","color":"#BE20C7"}
execute if entity @s[tag=blue.tr.coast] if entity @a[tag=blue.tr.killer,tag=!blue.tr.coast,advancements={blue:tr/blacklist={coast=false}},limit=1] run function blue:tr/inv/died/macro {trim:coast,translate:"Coast","color":"#C1C888"}
execute if entity @s[tag=blue.tr.snout] if entity @a[tag=blue.tr.killer,tag=!blue.tr.snout,advancements={blue:tr/blacklist={snout=false}},limit=1] run function blue:tr/inv/died/macro {trim:snout,translate:"Snout","color":"#F2B01A"}
execute if entity @s[tag=blue.tr.ward] if entity @a[tag=blue.tr.killer,tag=!blue.tr.ward,advancements={blue:tr/blacklist={ward=false}},limit=1] run function blue:tr/inv/died/macro {trim:ward,translate:"Ward","color":"#5C70AE"}
execute if entity @s[tag=blue.tr.bolt] if entity @a[tag=blue.tr.killer,tag=!blue.tr.bolt,advancements={blue:tr/blacklist={bolt=false}},limit=1] run function blue:tr/inv/died/macro {trim:bolt,translate:"Bolt","color":"#B65D1A"}
execute if entity @s[tag=blue.tr.flow] if entity @a[tag=blue.tr.killer,tag=!blue.tr.flow,advancements={blue:tr/blacklist={flow=false}},limit=1] run function blue:tr/inv/died/macro {trim:flow,translate:"Flow","color":"#85B2C5"}
execute if entity @s[tag=blue.tr.dune] if entity @a[tag=blue.tr.killer,tag=!blue.tr.dune,advancements={blue:tr/blacklist={dune=false}},limit=1] run function blue:tr/inv/died/macro {trim:dune,translate:"Dune","color":"#E7C547"}
execute if entity @s[tag=blue.tr.wild] if entity @a[tag=blue.tr.killer,tag=!blue.tr.wild,advancements={blue:tr/blacklist={wild=false}},limit=1] run function blue:tr/inv/died/macro {trim:wild,translate:"Wild","color":"#00D529"}
execute if entity @s[tag=blue.tr.tide] if entity @a[tag=blue.tr.killer,tag=!blue.tr.tide,advancements={blue:tr/blacklist={tide=false}},limit=1] run function blue:tr/inv/died/macro {trim:tide,translate:"Tide","color":"#199ADD"}
execute if entity @s[tag=blue.tr.host] if entity @a[tag=blue.tr.killer,tag=!blue.tr.host,advancements={blue:tr/blacklist={host=false}},limit=1] run function blue:tr/inv/died/macro {trim:host,translate:"Host","color":"#A34646"}
execute if entity @s[tag=blue.tr.eye] if entity @a[tag=blue.tr.killer,tag=!blue.tr.eye,advancements={blue:tr/blacklist={eye=false}},limit=1] run function blue:tr/inv/died/macro {trim:eye,translate:"Eye","color":"#1F8A46"}
execute if entity @s[tag=blue.tr.rib] if entity @a[tag=blue.tr.killer,tag=!blue.tr.rib,advancements={blue:tr/blacklist={rib=false}},limit=1] run function blue:tr/inv/died/macro {trim:rib,translate:"Rib","color":"#E6484B"}
execute if entity @s[tag=blue.tr.vex] if entity @a[tag=blue.tr.killer,tag=!blue.tr.vex,advancements={blue:tr/blacklist={vex=false}},limit=1] run function blue:tr/inv/died/macro {trim:vex,translate:"Vex","color":"#CFC6A5"}
tag @a[tag=blue.tr.killer,limit=1] remove blue.tr.killer
execute if score #.drop_temp blue.misc matches 0 run return 0
execute if entity @s[tag=blue.tr.trim.any] run function blue:tr/inv/force_update
playsound block.beacon.deactivate player @a[distance=..40] ~ ~ ~ 2 0.8
playsound block.beacon.deactivate player @a[distance=..40] ~ ~ ~ 2 1.9
particle enchant ~ ~1 ~ 0.3 0.4 0.3 0 64
particle enchant ~ ~2 ~ 0 2 0 0 16