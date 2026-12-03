tag @s add clases_sync
tag @s add sub_roleplayer
tag @s add cl_roleador
puffish_skills category unlock @s clases:cl_roleador
puffish_skills skills unlock @s clases:cl_roleador hub
puffish_skills points add @s clases:cl_roleador 6
puffish_skills skills unlock @s clases:cl_roleador roleplayer_1
puffish_skills skills unlock @s clases:cl_roleador roleplayer_2
puffish_skills skills unlock @s clases:cl_roleador roleplayer_3
tag @s remove clases_sync
scoreboard players set @s sub_roleplayer_roleador 3
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Roleplayer nivel 3", "color": "aqua"}
