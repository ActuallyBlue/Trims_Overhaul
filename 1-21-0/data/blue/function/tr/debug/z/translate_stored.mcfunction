data modify storage blue:trims temp.debug[-1] merge value {count:1,components:{}}
function blue:tr/debug/z/print_stored with storage blue:trims temp.debug[-1]
data remove storage blue:trims temp.debug[-1]
execute if data storage blue:trims temp.debug[0] run function blue:tr/debug/z/translate_stored