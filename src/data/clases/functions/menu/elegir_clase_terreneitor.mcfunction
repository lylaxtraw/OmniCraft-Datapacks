scoreboard players set @s ui_ok 1
scoreboard players set @s cl_sel 6
scoreboard players set @s sub_sel 99
tag @s add cl_terreneitor
tag @s add clases_sync
puffish_skills category unlock @s clases:cl_terreneitor
puffish_skills skills reset @s clases:cl_terreneitor
puffish_skills experience set @s clases:cl_terreneitor 0
puffish_skills skills unlock @s clases:cl_terreneitor hub
puffish_skills points set @s clases:cl_terreneitor 1
tag @s remove clases_sync
title @s times 10 70 20
title @s subtitle {"text": "Terreneitor", "color": "aqua"}
title @s title {"text": "Clase elegida", "color": "green", "bold": true}
title @s actionbar {"text":"Tienes 1 punto inicial para elegir una subclase","color":"yellow"}
team join cls_terreneitor @s
function clases:admin/faccion/actualizar
function clases:pranks/insignia
