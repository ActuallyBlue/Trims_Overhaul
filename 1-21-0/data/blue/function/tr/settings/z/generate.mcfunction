function blue:tr/settings/z/append with storage blue:trims temp.export.list[-1]
data remove storage blue:trims temp.export.list[-1]
execute if data storage blue:trims temp.export.list[0] run function blue:tr/settings/z/generate