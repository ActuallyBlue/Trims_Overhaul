function blue:tr/inv/transfer/target/store
execute unless score #.temp0 blue.misc matches 4 run return fail
execute unless score #.temp blue.misc matches 0 run return fail
$tag @a[tag=blue.tr.transfer_user,limit=1] remove blue.tr.$(trim)
$tag @s add blue.tr.$(trim)
function blue:tr/inv/transfer/target/change
function blue:shared/get_name
$data modify storage blue:trims temp.list set from storage blue:trims owners.$(trim)
function blue:tr/completion/z/list
execute as @a[tag=blue.tr.transfer_user,limit=1] run function blue:tr/debug/revoke/z/start_remove
$data modify storage blue:trims owners.$(trim) set from storage blue:trims temp.list
advancement grant @s[advancements={blue:tr/tags={trim_limit=false}}] only blue:tr/tags trim_limit
advancement grant @s[advancements={blue:tr/display/guides/ownership=false}] only blue:tr/display/guides/ownership
$tellraw @s [{"text":"- ","color":"dark_gray"},{"translate":"blue.tr.transfer.success","fallback":"%s gave you ownership over %s ","color":"gray","with":[{"selector":"@a[tag=blue.tr.transfer_user,limit=1]","color":"white"},{"translate":"$(translate)","color":"$(color)"}]},{"text":"ℹ","hoverEvent":{"action":"show_text","contents":{"translate":"blue.tr.info_shortcut","fallback":"Click here for a shortcut to the info menu","color":"gray"}},"hover_event":{"action":"show_text","value":{"translate":"blue.tr.info_shortcut","fallback":"Click here for a shortcut to the info menu","color":"gray"}},"clickEvent":{"action":"run_command","value":"/trigger Trims_Menu.BLUE set 50"},"click_event":{"action":"run_command","command":"/trigger Trims_Menu.BLUE set 50"},"color":"gray"}]