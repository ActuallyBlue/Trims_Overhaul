$data modify storage blue:trims temp.limit set value {type:"$(type)",check:{trim:{translate:"$(trim)"},user:"$(name)"}}
data remove storage blue:trims temp.limit.check.trim{translate:"-"}
data remove storage blue:trims temp.limit.check{user:"-"}.user
$execute unless data storage blue:trims temp.limit.check.trim unless data storage blue:trims temp.limit.check.user run return run function blue:tr/debug/logs/$(type)
function blue:tr/debug/logs/limit_view with storage blue:trims temp.limit