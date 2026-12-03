tag @s add clases_sync
tag @s add sub_aplanador
tag @s add cl_constructor
puffish_skills category unlock @s clases:cl_constructor
puffish_skills skills unlock @s clases:cl_constructor hub
puffish_skills points add @s clases:cl_constructor 1
puffish_skills skills unlock @s clases:cl_constructor aplanador_1
tag @s remove clases_sync
scoreboard players set @s sub_aplanador_constructor 1
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Aplanador nivel 1", "color": "aqua"}
