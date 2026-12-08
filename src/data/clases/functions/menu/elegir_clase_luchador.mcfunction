scoreboard players set @s ui_ok 1
scoreboard players set @s cl_sel 2
scoreboard players set @s sub_sel 99
tag @s add cl_luchador
tag @s add clases_sync
puffish_skills category unlock @s clases:cl_luchador
puffish_skills skills reset @s clases:cl_luchador
puffish_skills experience set @s clases:cl_luchador 0
puffish_skills skills unlock @s clases:cl_luchador hub
puffish_skills points set @s clases:cl_luchador 1
tag @s remove clases_sync
title @s times 10 70 20
title @s subtitle {"text": "Luchador", "color": "aqua"}
title @s title {"text": "Clase elegida", "color": "green", "bold": true}
title @s actionbar {"text": "Tienes 1 punto inicial para elegir una subclase","color":"yellow"}
team join cls_luchador @s
function clases:admin/faccion/actualizar
function clases:pranks/insignia
