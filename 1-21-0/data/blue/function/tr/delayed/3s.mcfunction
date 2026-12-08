scoreboard players set #.60 blue.misc 0
execute if score #.tr.objective_type blue.config matches 2 run function blue:tr/tasks/loop
execute if score #.tr.trim_locator_bar blue.config matches 1 as @a run function blue:tr/delayed/locator_bar
execute unless score #.18s blue.misc matches 5.. run return run scoreboard players add #.18s blue.misc 1
  scoreboard players reset #.18s blue.misc
  execute store success score #.tr.entity_exists blue.misc if entity @e[tag=blue.tr.entity,limit=1]
  execute as @a[predicate=blue:tr/armored_elytra] run function blue:tr/delayed/armored_elytra_compat
  tag @a[tag=blue.tr.current_tick] remove blue.tr.current_tick
  tag @a[tag=blue.tr.wild.cd] remove blue.tr.wild.cd
  execute unless score #.36s blue.misc matches 1.. run return run scoreboard players add #.36s blue.misc 1
    scoreboard players reset #.36s blue.misc
    execute if data storage blue:trims stored_items[0] run function blue:tr/inv/item/return/start
    execute if score #.tr.limit_owned_trims blue.config matches 1.. as @a run function blue:tr/delayed/trim_limit
    execute if entity @a[scores={color=0},limit=1] run schedule function blue:tr/delayed/color_compat 3t
    execute as @a[gamemode=creative,advancements={blue:tr/tags={tutorial_creative=false}}] at @s run function blue:tr/delayed/creative_guide
    execute as @a[advancements={blue:tr/tags={tutorial_new_player=false}}] at @s run function blue:tr/delayed/player_guide
    scoreboard players reset @a[scores={Trims_Menu.BLUE=..-1}] Trims_Menu.BLUE
    scoreboard players enable @a Trims_Menu.BLUE
    tag @a[tag=blue.tr.trusted_player] remove blue.tr.trusted_player
    tag @a[tag=blue.tr.rtd_cooldown] remove blue.tr.rtd_cooldown
    execute unless score #.108s blue.misc matches 2.. run return run scoreboard players add #.108s blue.misc 1
      scoreboard players reset #.108s blue.misc
      execute store result score #.difficulty blue.misc run difficulty
      execute if score #.difficulty blue.misc matches 3.. unless data storage blue:trims merge.tnt{fuse:50s} run return run data modify storage blue:trims merge.tnt merge value {fuse:50s,explosion_power:2}
      execute if score #.difficulty blue.misc matches 2 unless data storage blue:trims merge.tnt{fuse:40s} run return run data modify storage blue:trims merge.tnt merge value {fuse:40s,explosion_power:2.5}
      execute if score #.difficulty blue.misc matches ..1 unless data storage blue:trims merge.tnt{fuse:30s} run data modify storage blue:trims merge.tnt merge value {fuse:30s,explosion_power:3}