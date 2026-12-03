tellraw @s {"text": "══ Árbol de clases ══", "color": "gold", "bold": true}
execute if score @s cl_sel matches 0 run function clases:menu/lista_clases
execute if score @s cl_sel matches 1 if score @s sub_sel matches 0 run function clases:menu/lista_subs_constructor
execute if score @s cl_sel matches 1 if score @s sub_sel matches 99 run function clases:menu/lista_subs_constructor
execute if score @s cl_sel matches 2 if score @s sub_sel matches 0 run function clases:menu/lista_subs_luchador
execute if score @s cl_sel matches 2 if score @s sub_sel matches 99 run function clases:menu/lista_subs_luchador
execute if score @s cl_sel matches 3 if score @s sub_sel matches 0 run function clases:menu/lista_subs_roleador
execute if score @s cl_sel matches 3 if score @s sub_sel matches 99 run function clases:menu/lista_subs_roleador
execute if score @s cl_sel matches 4 if score @s sub_sel matches 0 run function clases:menu/lista_subs_tecnico
execute if score @s cl_sel matches 4 if score @s sub_sel matches 99 run function clases:menu/lista_subs_tecnico
execute unless score @s cl_sel matches 0 if score @s sub_sel matches 1..39 run function clases:menu/resumen
execute if score @s cl_casual matches 10.. if score @s casual_picks > @s casual_used run tellraw @s {"text": "[Elegir perk de Casual]", "color": "gold", "clickEvent": {"action": "run_command", "value": "/trigger skilltree set 500"}, "hoverEvent": {"action": "show_text", "contents": "Tienes puntos de perk sin gastar"}}
execute unless score @s cl_sel matches 0 run tellraw @s {"text": "[Reiniciar árbol]", "color": "red", "clickEvent": {"action": "run_command", "value": "/trigger skilltree set 900"}, "hoverEvent": {"action": "show_text", "contents": "Empezar de cero para cambiar clase/subclase"}}
execute unless score @s cl_sel matches 0 run tellraw @s {"text": "[Convertir XP]", "color": "green", "clickEvent": {"action": "run_command", "value": "/trigger convertir set 1"}, "hoverEvent": {"action": "show_text", "contents": "Cambia niveles de XP por XP de árbol"}}
