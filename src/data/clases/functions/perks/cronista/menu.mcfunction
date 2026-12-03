tellraw @s [{"text": "── Cronista · nivel ", "color": "gold"}, {"score": {"name": "@s", "objective": "sub_cronista"}, "color": "yellow"}, {"text": " ──", "color": "gold"}]
tellraw @s {"text": "[← Pestañas de perks]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 1"}, "hoverEvent": {"action": "show_text", "contents": "Volver al selector de pestañas"}}
execute if score @s sub_cronista matches 1.. run tellraw @s {"text": "Nv 1: Coste de reparación -5% (equivalente al descuento de XP)", "color": "green"}
execute unless score @s sub_cronista matches 1.. run tellraw @s {"text": "Nv 1: ???", "color": "dark_gray"}
execute if score @s sub_cronista matches 2.. run tellraw @s [{"text": "Nv 2: Visión nocturna 30 s ", "color": "green"}, {"text": "[Usar · 3 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 2602"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_cronista matches 2.. run tellraw @s {"text": "Nv 2: ???", "color": "dark_gray"}
execute if score @s sub_cronista matches 3.. run tellraw @s [{"text": "Nv 3: Kit pequeño: libros, papel y tinta ", "color": "green"}, {"text": "[Usar · 3 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 2603"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_cronista matches 3.. run tellraw @s {"text": "Nv 3: ???", "color": "dark_gray"}
execute if score @s sub_cronista matches 4.. run tellraw @s [{"text": "Nv 4: Kit mediano: libros firmados y estanterías ", "color": "green"}, {"text": "[Usar · 6 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 2604"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_cronista matches 4.. run tellraw @s {"text": "Nv 4: ???", "color": "dark_gray"}
execute if score @s sub_cronista matches 5.. run tellraw @s {"text": "Nv 5: Coste de reparación -10%", "color": "green"}
execute unless score @s sub_cronista matches 5.. run tellraw @s {"text": "Nv 5: ???", "color": "dark_gray"}
execute if score @s sub_cronista matches 6.. run tellraw @s [{"text": "Nv 6: Velocidad 60 s ", "color": "green"}, {"text": "[Usar · 6 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 2606"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_cronista matches 6.. run tellraw @s {"text": "Nv 6: ???", "color": "dark_gray"}
execute if score @s sub_cronista matches 7.. run tellraw @s [{"text": "Nv 7: Visión nocturna y velocidad 120 s ", "color": "green"}, {"text": "[Usar · 12 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 2607"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_cronista matches 7.. run tellraw @s {"text": "Nv 7: ???", "color": "dark_gray"}
execute if score @s sub_cronista matches 8.. run tellraw @s [{"text": "Nv 8: Kit grande con un ítem raro: libros y un libro encantado ", "color": "green"}, {"text": "[Usar · 12 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 2608"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_cronista matches 8.. run tellraw @s {"text": "Nv 8: ???", "color": "dark_gray"}
execute if score @s sub_cronista matches 9.. run tellraw @s {"text": "Nv 9: Coste de reparación -15%", "color": "green"}
execute unless score @s sub_cronista matches 9.. run tellraw @s {"text": "Nv 9: ???", "color": "dark_gray"}
execute if score @s sub_cronista matches 10.. run tellraw @s [{"text": "Nv 10: Coste de reparación -20%, efecto de 180 s y kit final", "color": "green"}, {"text": "[Usar · 24 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 2610"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_cronista matches 10.. run tellraw @s {"text": "Nv 10: ???", "color": "dark_gray"}
