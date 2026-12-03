tag @s add clases_sync
tag @s add sub_lore_builder
tag @s add cl_roleador
puffish_skills category unlock @s clases:cl_roleador
puffish_skills skills unlock @s clases:cl_roleador hub
puffish_skills points add @s clases:cl_roleador 444
puffish_skills skills unlock @s clases:cl_roleador lore_builder_1
puffish_skills skills unlock @s clases:cl_roleador lore_builder_2
puffish_skills skills unlock @s clases:cl_roleador lore_builder_3
puffish_skills skills unlock @s clases:cl_roleador lore_builder_4
puffish_skills skills unlock @s clases:cl_roleador lore_builder_5
puffish_skills skills unlock @s clases:cl_roleador lore_builder_6
puffish_skills skills unlock @s clases:cl_roleador lore_builder_7
puffish_skills skills unlock @s clases:cl_roleador lore_builder_8
puffish_skills skills unlock @s clases:cl_roleador lore_builder_9
puffish_skills skills unlock @s clases:cl_roleador lore_builder_10
tag @s remove clases_sync
scoreboard players set @s sub_lore_builder_roleador 10
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Lore builder nivel 10", "color": "aqua"}
