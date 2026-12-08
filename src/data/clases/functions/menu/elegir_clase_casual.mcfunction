scoreboard players set @s ui_ok 1
scoreboard players set @s cl_sel 5
scoreboard players set @s sub_sel 99
tag @s add cl_casual
tag @s add clases_sync
puffish_skills category unlock @s clases:cl_casual
puffish_skills skills reset @s clases:cl_casual
puffish_skills experience set @s clases:cl_casual 0
puffish_skills points set @s clases:cl_casual 0
tag @s remove clases_sync
title @s times 10 70 20
title @s subtitle {"text": "Casual", "color": "aqua"}
title @s title {"text": "Clase elegida", "color": "green", "bold": true}
team join cls_casual @s
title @s title {"text":"Clase elegida","color":"green","bold":true}
title @s actionbar {"text":"Casual no tiene subclase ni punto inicial libre","color":"yellow"}
function clases:admin/faccion/actualizar
title @s title {"text":"Clase elegida","color":"green","bold":true}
title @s actionbar {"text":"Casual: cada hito mejora uno de tus cuatro perks","color":"yellow"}

execute if score @s onboarding matches 1 run function clases:onboarding/horas
function clases:pranks/insignia
