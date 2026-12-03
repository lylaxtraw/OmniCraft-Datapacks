tag @s add clases_sync
tag @s add sub_bardo
tag @s add cl_roleador
puffish_skills category unlock @s clases:cl_roleador
puffish_skills skills unlock @s clases:cl_roleador hub
puffish_skills points add @s clases:cl_roleador 1
puffish_skills skills unlock @s clases:cl_roleador bardo_1
tag @s remove clases_sync
scoreboard players set @s sub_bardo_roleador 1
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Bardo nivel 1", "color": "aqua"}
