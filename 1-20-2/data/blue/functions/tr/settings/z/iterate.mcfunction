$execute unless score $(s) blue.config matches $(v) run data modify storage blue:trims temp.export.display append value "$(s)"
$execute unless score $(s) blue.config matches $(v) run scoreboard players set $(s) blue.config $(v)
data remove storage blue:trims temp.export.input[-1]
execute if data storage blue:trims temp.export.input[0] run function blue:tr/settings/z/iterate with storage blue:trims temp.export.input[-1]