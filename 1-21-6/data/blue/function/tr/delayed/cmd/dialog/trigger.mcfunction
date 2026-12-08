execute if entity @s[advancements={blue:tr/tags={prefer_chat=true}}] run return fail
execute if score #.temp Trims_Menu.BLUE matches 1 run function blue:tr/delayed/cmd/dialog/main
execute if score #.temp Trims_Menu.BLUE matches 2 if entity @s[tag=!blue.trim_disabled] run function blue:tr/delayed/cmd/ability_off
execute if score #.temp Trims_Menu.BLUE matches 2 if entity @s[tag=blue.trim_disabled] run function blue:tr/delayed/cmd/ability_on
execute if score @s Trims_Menu.BLUE matches 2 run function blue:tr/delayed/cmd/dialog/main
execute if score #.temp Trims_Menu.BLUE matches 3..4 run function blue:tr/delayed/cmd/dialog/owners
execute if score #.temp Trims_Menu.BLUE matches 5 run advancement grant @s only blue:tr/display/guides/wiki
execute if score #.temp Trims_Menu.BLUE matches 5 run dialog show @s {type:"multi_action",pause:false,after_action:"none",title:["",{"text":"✦ ","color":"#2f8a57"},{"translate":"blue.tr.trims_overhaul","fallback":"Trims Overhaul","color":"#3aa56a","bold":true},{"text":"  ›  ","color":"#2f8a57"},{"translate":"blue.tr.menu.links","fallback":"[Links]","color":"#80cbc4","underlined":true}],body:[{type:"plain_message",contents:[{"text":"/     v4.1.0     \\\n","color":"gray"},{"translate":"blue.pack_credit","fallback":"By ActuallyBlue"}]},{type:"plain_message",contents:[{"translate":"blue.beg_for_followers","fallback":"Following on Modrinth would be greatly appreciated"},{"text":"\n┌ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ┐","color":"gray"}]}],columns:1,actions:[{label:{"translate":"blue.resource_pack_button","fallback":"[Resource Pack]","color":"#1bd96a"},action:{type:"open_url",url:"https://modrinth.com/project/lBHH38D3"}},{width:140,label:{"translate":"blue.modrinth_button","fallback":"[Modrinth]","color":"#1bd96a"},action:{type:"open_url",url:"https://modrinth.com/project/lBHH38D3"}},{width:130,label:{"translate":"blue.discord_button","fallback":"[Discord]","color":"#7289da"},action:{type:"open_url",url:"https://discord.gg/TsC8AnaZeV"}},{width:120,label:{"translate":"blue.github_button","fallback":"[GitHub]","color":"#797b83"},action:{type:"open_url",url:"https://github.com/ActuallyBlue/Trims_Overhaul"}},{width:110,label:{"translate":"blue.wiki_button","fallback":"[Wiki]","color":"#797b83"},action:{type:"open_url",url:"https://github.com/ActuallyBlue/Trims_Overhaul/wiki"}}],exit_action:{label:["",{"text":"← ","color":"#5ad18a"},{"translate":"gui.back"}],action:{type:"run_command",command:"trigger Trims_Menu.BLUE set 1"}}}
execute if score #.temp Trims_Menu.BLUE matches 5 at @s run playsound ui.cartography_table.take_result player @s ~ ~ ~ 0.5 1.3
execute if score #.temp Trims_Menu.BLUE matches 6 run dialog clear @s
execute if score #.temp Trims_Menu.BLUE matches 6 run function blue:tr/delayed/cmd/settings
execute if score #.temp Trims_Menu.BLUE matches 7 run function blue:tr/delayed/cmd/trim_settings
execute if score #.temp Trims_Menu.BLUE matches 8 run function blue:shared/particles
execute if score #.temp Trims_Menu.BLUE matches 8 run function blue:tr/delayed/cmd/dialog/main
execute if score #.temp Trims_Menu.BLUE matches 9 run function blue:tr/delayed/cmd/dialog/admin
execute if score #.temp Trims_Menu.BLUE matches 10 run function blue:tr/delayed/cmd/combat
execute if score #.temp Trims_Menu.BLUE matches 20 run function blue:tr/delayed/cmd/dialog/transfer
execute if score #.temp Trims_Menu.BLUE matches 21..49 run function blue:tr/delayed/cmd/transfer
execute if score #.temp Trims_Menu.BLUE matches 50 run dialog show @s {type:"multi_action",pause:false,after_action:"none",title:["",{"text":"✦ ","color":"#2f8a57"},{"translate":"blue.tr.trims_overhaul","fallback":"Trims Overhaul","color":"#3aa56a","bold":true},{"text":"  ›  ","color":"#2f8a57"},{"translate":"blue.tr.menu.info","fallback":"[Info]","color":"#ce93d8","underlined":true}],body:{type:"item",item:{id:"book"},show_decorations:false,show_tooltip:false,description:{contents:["",{"translate":"blue.tr.info.badges","fallback":"[Badges]"},"\n",{"translate":"blue.tr.info.badges_hover","fallback":"Certain abilities will have a 'badge' at the end of the description\n- %s has different effects depending on if the target is trusted\n- %s dependent on whether or not the user was hit recently\n- %s universal hoverable note for clarification or extra details","color":"gray","with":[{"text":"⛨","color":"white"},{"text":"⚔","color":"white"},{"text":"ℹ","color":"white"}]}],width:250}},actions:[{label:{"text":"✎ ","color":"#ce93d8","extra":[{"translate":"blue.tr.menu.description","fallback":"[Description]","color":"white"}]},tooltip:{"translate":"blue.tr.info.description_hover","fallback":"Full description of the held or current trim, possibly a menu","color":"gray"},action:{type:"run_command",command:"trigger Trims_Menu.BLUE set 51"}},{label:{"text":"⚑ ","color":"#ce93d8","extra":[{"translate":"blue.tr.info.objectives","fallback":"[Objectives]","extra":[{"text":" ↗","bold":true}],"color":"white"}]},tooltip:{"translate":"blue.tr.info.objectives_hover","fallback":"Unlocked, Blacklisted, and Completed Objectives","color":"gray"},action:{type:"run_command",command:"trigger Trims_Menu.BLUE set 53"}}],exit_action:{label:["",{"text":"← ","color":"#5ad18a"},{"translate":"gui.back"}],action:{type:"run_command",command:"trigger Trims_Menu.BLUE set 1"}}}
execute if score #.temp Trims_Menu.BLUE matches 50 at @s run playsound ui.cartography_table.take_result player @s ~ ~ ~ 0.5 1.3
execute if score #.temp Trims_Menu.BLUE matches 51..80 run function blue:tr/delayed/cmd/dialog/description
execute if score #.temp Trims_Menu.BLUE matches 100 run function blue:tr/delayed/cmd/shortcut
execute if score #.temp Trims_Menu.BLUE matches 101 run function blue:tr/delayed/cmd/toggle_auto_desc
execute if score #.temp Trims_Menu.BLUE matches 102 run dialog clear @s
execute if score #.temp Trims_Menu.BLUE matches 102 run function blue:tr/delayed/cmd/toggle_chat_preference
execute if score #.temp Trims_Menu.BLUE matches 500..550 run dialog clear @s
execute if score #.temp Trims_Menu.BLUE matches 500..550 run function blue:tr/inv/transfer/confirm
execute if score #.temp Trims_Menu.BLUE matches 999 run function blue:tr/delayed/cmd/trust/compact
execute if score #.temp Trims_Menu.BLUE matches 1000..10000 run function blue:tr/delayed/cmd/dialog/trust
execute if score #.temp Trims_Menu.BLUE matches 200600 run function blue:tr/delayed/cmd/toggle_tutorials
execute if score #.temp Trims_Menu.BLUE matches 987601..987618 run function blue:tr/delayed/cmd/relinquish
execute if score #.temp Trims_Menu.BLUE matches 3951287 run dialog clear @s
execute if score #.temp Trims_Menu.BLUE matches 3951287 run function blue:tr/debug/get_world_data
scoreboard players reset @s Trims_Menu.BLUE
scoreboard players enable @s Trims_Menu.BLUE
return 1