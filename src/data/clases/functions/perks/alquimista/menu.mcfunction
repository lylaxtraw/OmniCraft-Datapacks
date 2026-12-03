tellraw @s [{"text": "── Alquimista · nivel ", "color": "gold"}, {"score": {"name": "@s", "objective": "sub_alquimista"}, "color": "yellow"}, {"text": " ──", "color": "gold"}]
tellraw @s {"text": "[← Pestañas de perks]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 1"}, "hoverEvent": {"action": "show_text", "contents": "Volver al selector de pestañas"}}
execute if score @s sub_alquimista matches 1.. run tellraw @s [{"text": "Nv 1: Kit pequeño: verruga del Nether y botellas ", "color": "green"}, {"text": "[Usar · 3 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 3901"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_alquimista matches 1.. run tellraw @s {"text": "Nv 1: ???", "color": "dark_gray"}
execute if score @s sub_alquimista matches 2.. run tellraw @s {"text": "Nv 2: Fortuna +5% (reemplaza conservar ingredientes)", "color": "green"}
execute unless score @s sub_alquimista matches 2.. run tellraw @s {"text": "Nv 2: ???", "color": "dark_gray"}
execute if score @s sub_alquimista matches 3.. run tellraw @s [{"text": "Nv 3: Fuerza 30 s ", "color": "green"}, {"text": "[Usar · 3 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 3903"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_alquimista matches 3.. run tellraw @s {"text": "Nv 3: ???", "color": "dark_gray"}
execute if score @s sub_alquimista matches 4.. run tellraw @s [{"text": "Nv 4: Velocidad 60 s ", "color": "green"}, {"text": "[Usar · 6 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 3904"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_alquimista matches 4.. run tellraw @s {"text": "Nv 4: ???", "color": "dark_gray"}
execute if score @s sub_alquimista matches 5.. run tellraw @s {"text": "Nv 5: Fortuna +10%", "color": "green"}
execute unless score @s sub_alquimista matches 5.. run tellraw @s {"text": "Nv 5: ???", "color": "dark_gray"}
execute if score @s sub_alquimista matches 6.. run tellraw @s [{"text": "Nv 6: Kit mediano: pociones básicas y botellas ", "color": "green"}, {"text": "[Usar · 6 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 3906"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_alquimista matches 6.. run tellraw @s {"text": "Nv 6: ???", "color": "dark_gray"}
execute if score @s sub_alquimista matches 7.. run tellraw @s [{"text": "Nv 7: Fuerza y velocidad 120 s ", "color": "green"}, {"text": "[Usar · 12 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 3907"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_alquimista matches 7.. run tellraw @s {"text": "Nv 7: ???", "color": "dark_gray"}
execute if score @s sub_alquimista matches 8.. run tellraw @s [{"text": "Nv 8: Kit grande con un ítem raro: pociones y un ingrediente raro ", "color": "green"}, {"text": "[Usar · 12 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 3908"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_alquimista matches 8.. run tellraw @s {"text": "Nv 8: ???", "color": "dark_gray"}
execute if score @s sub_alquimista matches 9.. run tellraw @s {"text": "Nv 9: Fortuna +15% y curación +5%", "color": "green"}
execute unless score @s sub_alquimista matches 9.. run tellraw @s {"text": "Nv 9: ???", "color": "dark_gray"}
execute if score @s sub_alquimista matches 10.. run tellraw @s [{"text": "Nv 10: Fortuna +20%, efecto de 180 s y kit final", "color": "green"}, {"text": "[Usar · 24 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 3910"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_alquimista matches 10.. run tellraw @s {"text": "Nv 10: ???", "color": "dark_gray"}
