$data modify storage blue:trims temp.export.result append value {s:"$(s)",v:-999}
$execute store result storage blue:trims temp.export.result[-1].v int 1 run scoreboard players get $(s) blue.config