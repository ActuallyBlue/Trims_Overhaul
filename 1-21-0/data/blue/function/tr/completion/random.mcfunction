data modify storage blue:trims temp.random set value []
execute if entity @s[tag=!blue.tr.rib,advancements={blue:tr/blacklist={rib=false}}] run data modify storage blue:trims temp.random append value {id:"rib"}
execute if entity @s[tag=!blue.tr.silence,advancements={blue:tr/blacklist={silence=false}}] run data modify storage blue:trims temp.random append value {id:"silence"}
execute if entity @s[tag=!blue.tr.tide,advancements={blue:tr/blacklist={tide=false}}] run data modify storage blue:trims temp.random append value {id:"tide"}
execute if entity @s[tag=!blue.tr.shaper,advancements={blue:tr/blacklist={shaper=false}}] run data modify storage blue:trims temp.random append value {id:"shaper"}
execute if entity @s[tag=!blue.tr.spire,advancements={blue:tr/blacklist={spire=false}}] run data modify storage blue:trims temp.random append value {id:"spire"}
execute if entity @s[tag=!blue.tr.eye,advancements={blue:tr/blacklist={eye=false}}] run data modify storage blue:trims temp.random append value {id:"eye"}
execute if entity @s[tag=!blue.tr.vex,advancements={blue:tr/blacklist={vex=false}}] run data modify storage blue:trims temp.random append value {id:"vex"}
execute if entity @s[tag=!blue.tr.flow,advancements={blue:tr/blacklist={flow=false}}] run data modify storage blue:trims temp.random append value {id:"flow"}
execute if entity @s[tag=!blue.tr.wayfinder,advancements={blue:tr/blacklist={wayfinder=false}}] run data modify storage blue:trims temp.random append value {id:"wayfinder"}
execute if entity @s[tag=!blue.tr.wild,advancements={blue:tr/blacklist={wild=false}}] run data modify storage blue:trims temp.random append value {id:"wild"}
execute if entity @s[tag=!blue.tr.raiser,advancements={blue:tr/blacklist={raiser=false}}] run data modify storage blue:trims temp.random append value {id:"raiser"}
execute if entity @s[tag=!blue.tr.snout,advancements={blue:tr/blacklist={snout=false}}] run data modify storage blue:trims temp.random append value {id:"snout"}
execute if entity @s[tag=!blue.tr.dune,advancements={blue:tr/blacklist={dune=false}}] run data modify storage blue:trims temp.random append value {id:"dune"}
execute if entity @s[tag=!blue.tr.sentry,advancements={blue:tr/blacklist={sentry=false}}] run data modify storage blue:trims temp.random append value {id:"sentry"}
execute if entity @s[tag=!blue.tr.host,advancements={blue:tr/blacklist={host=false}}] run data modify storage blue:trims temp.random append value {id:"host"}
execute if entity @s[tag=!blue.tr.coast,advancements={blue:tr/blacklist={coast=false}}] run data modify storage blue:trims temp.random append value {id:"coast"}
execute if entity @s[tag=!blue.tr.ward,advancements={blue:tr/blacklist={ward=false}}] run data modify storage blue:trims temp.random append value {id:"ward"}
execute if entity @s[tag=!blue.tr.bolt,advancements={blue:tr/blacklist={bolt=false}}] run data modify storage blue:trims temp.random append value {id:"bolt"}
execute store result score #.temp blue.misc run data get storage blue:trims temp.random
execute store result storage blue:trims temp.int int 1 run scoreboard players remove #.temp blue.misc 1
function blue:tr/completion/z/get_index with storage blue:trims temp
scoreboard players set #.objective_temp blue.misc 3
function blue:tr/completion/z/randomize with storage blue:trims temp
scoreboard players reset #.objective_temp blue.misc
data remove storage blue:trims temp.random