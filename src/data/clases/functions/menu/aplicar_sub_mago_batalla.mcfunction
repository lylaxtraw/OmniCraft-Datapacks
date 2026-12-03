scoreboard players set @s ui_ok 1
scoreboard players set @s sub_sel 16
tag @s add sub_mago_batalla
title @s times 10 70 20
title @s subtitle {"text": "Mago de batalla", "color": "aqua"}
title @s title {"text": "Subclase elegida", "color": "green", "bold": true}
title @s actionbar {"text": "Consulta tu progreso con /trigger skilltree", "color": "yellow"}

execute if score @s onboarding matches 1 run function clases:onboarding/horas
