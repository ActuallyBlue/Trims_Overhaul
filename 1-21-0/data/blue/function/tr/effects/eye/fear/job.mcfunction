playsound entity.villager.work_cartographer player @s ~ ~ ~ 3 0.5
tag @s add blue.tr.eye.job
effect give @s blindness 7 0 true
title @s times 0 120 22
title @s subtitle {"translate":"blue.trims_placeholder","fallback":"","with":[{"translate":"mxsfit","font":"blue:tr/glyphs"}]}
title @s title ""
schedule function blue:tr/effects/eye/fear/job_undo 160t append