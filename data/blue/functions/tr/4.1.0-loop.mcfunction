execute if data storage blue:trims temp.update_logs[-1].by run data modify storage blue:trims logs.relinquishes prepend from storage blue:trims temp.update_logs[-1]
execute unless data storage blue:trims temp.update_logs[-1].by run data modify storage blue:trims logs.completions prepend from storage blue:trims temp.update_logs[-1]
data remove storage blue:trims temp.update_logs[-1]
execute if data storage blue:trims temp.update_logs[0] run function blue:tr/4.1.0-loop