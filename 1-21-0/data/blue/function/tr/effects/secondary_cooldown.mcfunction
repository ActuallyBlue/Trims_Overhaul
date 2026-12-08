scoreboard players remove @s blue.tr.secondary_cooldown 1
execute if score @s blue.tr.secondary_cooldown matches 1.. run return fail
scoreboard players reset @s blue.tr.secondary_cooldown
playsound block.amethyst_block.step player @s ~ ~ ~ 1.1 1.9
execute if entity @s[tag=blue.tr.trim.spire] run return run title @s actionbar [{"translate":"blue.tr.guidance_name","fallback":"Guidance","color":"#BE20C7"},{"translate":"blue.tr.ability_available","fallback":" is now available","color":"gray"}]
execute if entity @s[tag=blue.tr.trim.tide] run return run title @s actionbar [{"translate":"blue.tr.tidal_surge_name","fallback":"Tidal Surge","color":"#199ADD"},{"translate":"blue.tr.ability_available","fallback":" is now available","color":"gray"}]
execute if entity @s[tag=blue.tr.trim.rib] run return run title @s actionbar [{"translate":"blue.tr.ashen_trance","fallback":"Ashen Trance","color":"#E6484B"},{"translate":"blue.tr.ability_available","fallback":" is now available","color":"gray"}]
execute if entity @s[tag=blue.tr.trim.ward] run title @s actionbar [{"translate":"blue.tr.last_resort_name","fallback":"Last Resort","color":"#5C70AE"},{"translate":"blue.tr.ability_available","fallback":" is now available","color":"gray"}]