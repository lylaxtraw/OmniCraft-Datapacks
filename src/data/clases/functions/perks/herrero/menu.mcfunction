tellraw @s [{"text": "── Herrero · nivel ", "color": "gold"}, {"score": {"name": "@s", "objective": "sub_herrero"}, "color": "yellow"}, {"text": " ──", "color": "gold"}]
tellraw @s {"text": "[← Pestañas de perks]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 1"}, "hoverEvent": {"action": "show_text", "contents": "Volver al selector de pestañas"}}
execute if score @s sub_herrero matches 1.. run tellraw @s [{"text": "Nv 1: Prisa 30 s ", "color": "green"}, {"text": "[Usar · 3 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 2101"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_herrero matches 1.. run tellraw @s {"text": "Nv 1: ???", "color": "dark_gray"}
execute if score @s sub_herrero matches 2.. run tellraw @s [{"text": "Nv 2: Kit pequeño: lingotes de hierro y carbón ", "color": "green"}, {"text": "[Usar · 3 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 2102"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_herrero matches 2.. run tellraw @s {"text": "Nv 2: ???", "color": "dark_gray"}
execute if score @s sub_herrero matches 3.. run tellraw @s {"text": "Nv 3: Coste de reparación -5% (reemplaza el menor desgaste)", "color": "green"}
execute unless score @s sub_herrero matches 3.. run tellraw @s {"text": "Nv 3: ???", "color": "dark_gray"}
execute if score @s sub_herrero matches 4.. run tellraw @s {"text": "Nv 4: Coste de reparación -10%", "color": "green"}
execute unless score @s sub_herrero matches 4.. run tellraw @s {"text": "Nv 4: ???", "color": "dark_gray"}
execute if score @s sub_herrero matches 5.. run tellraw @s [{"text": "Nv 5: Resistencia al fuego 60 s (general) ", "color": "green"}, {"text": "[Usar · 6 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 2105"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_herrero matches 5.. run tellraw @s {"text": "Nv 5: ???", "color": "dark_gray"}
execute if score @s sub_herrero matches 6.. run tellraw @s [{"text": "Nv 6: Kit mediano: lingotes de hierro y oro, y carbón ", "color": "green"}, {"text": "[Usar · 6 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 2106"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_herrero matches 6.. run tellraw @s {"text": "Nv 6: ???", "color": "dark_gray"}
execute if score @s sub_herrero matches 7.. run tellraw @s [{"text": "Nv 7: Kit grande con un ítem raro: bloques de metales ", "color": "green"}, {"text": "[Usar · 12 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 2107"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_herrero matches 7.. run tellraw @s {"text": "Nv 7: ???", "color": "dark_gray"}
execute if score @s sub_herrero matches 8.. run tellraw @s {"text": "Nv 8: Coste de reparación -15% (no repara equipo automáticamente)", "color": "green"}
execute unless score @s sub_herrero matches 8.. run tellraw @s {"text": "Nv 8: ???", "color": "dark_gray"}
execute if score @s sub_herrero matches 9.. run tellraw @s [{"text": "Nv 9: Resistencia al fuego y prisa 120 s ", "color": "green"}, {"text": "[Usar · 12 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 2109"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_herrero matches 9.. run tellraw @s {"text": "Nv 9: ???", "color": "dark_gray"}
execute if score @s sub_herrero matches 10.. run tellraw @s [{"text": "Nv 10: Coste de reparación -20%, efecto de 180 s y kit final", "color": "green"}, {"text": "[Usar · 24 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 2110"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_herrero matches 10.. run tellraw @s {"text": "Nv 10: ???", "color": "dark_gray"}
