scoreboard objectives add blue.tr.admin_target dummy
$scoreboard players set @s blue.tr.admin_target $(id)
function blue:tr/delayed/cmd/dialog/player {run:'',page:0}