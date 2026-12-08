scoreboard players set @s ui_ok 1
scoreboard players set @s cl_sel 3
scoreboard players set @s sub_sel 99
tag @s add cl_roleador
tag @s add clases_sync
puffish_skills category unlock @s clases:cl_roleador
puffish_skills skills reset @s clases:cl_roleador
puffish_skills experience set @s clases:cl_roleador 0
puffish_skills skills unlock @s clases:cl_roleador hub
puffish_skills points set @s clases:cl_roleador 1
tag @s remove clases_sync
title @s times 10 70 20
title @s subtitle {"text": "Roleador", "color": "aqua"}
title @s title {"text": "Clase elegida", "color": "green", "bold": true}
title @s actionbar {"text": "Tienes 1 punto inicial para elegir una subclase","color":"yellow"}
team join cls_roleador @s
function clases:admin/faccion/actualizar
function clases:pranks/insignia
