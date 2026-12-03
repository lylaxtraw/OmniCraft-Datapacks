tag @s add clases_sync
tag @s add sub_lider_faccion
tag @s add cl_roleador
puffish_skills category unlock @s clases:cl_roleador
puffish_skills skills unlock @s clases:cl_roleador hub
puffish_skills points add @s clases:cl_roleador 444
puffish_skills skills unlock @s clases:cl_roleador lider_faccion_1
puffish_skills skills unlock @s clases:cl_roleador lider_faccion_2
puffish_skills skills unlock @s clases:cl_roleador lider_faccion_3
puffish_skills skills unlock @s clases:cl_roleador lider_faccion_4
puffish_skills skills unlock @s clases:cl_roleador lider_faccion_5
puffish_skills skills unlock @s clases:cl_roleador lider_faccion_6
puffish_skills skills unlock @s clases:cl_roleador lider_faccion_7
puffish_skills skills unlock @s clases:cl_roleador lider_faccion_8
puffish_skills skills unlock @s clases:cl_roleador lider_faccion_9
puffish_skills skills unlock @s clases:cl_roleador lider_faccion_10
tag @s remove clases_sync
scoreboard players set @s sub_lider_faccion_roleador 10
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Líder de facción nivel 10", "color": "aqua"}
