tellraw @s [{"text": "── Machinery · nivel ", "color": "gold"}, {"score": {"name": "@s", "objective": "sub_machinery"}, "color": "yellow"}, {"text": " ──", "color": "gold"}]
tellraw @s {"text": "[← Pestañas de perks]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 1"}, "hoverEvent": {"action": "show_text", "contents": "Volver al selector de pestañas"}}
execute if score @s sub_machinery matches 1.. run tellraw @s [{"text": "Nv 1: Kit pequeño: redstone y repetidores ", "color": "green"}, {"text": "[Usar · 3 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 3301"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_machinery matches 1.. run tellraw @s {"text": "Nv 1: ???", "color": "dark_gray"}
execute if score @s sub_machinery matches 2.. run tellraw @s {"text": "Nv 2: Más redstone y cuarzo al picar, 5% (general) ", "color": "green"}
execute unless score @s sub_machinery matches 2.. run tellraw @s {"text": "Nv 2: ???", "color": "dark_gray"}
execute if score @s sub_machinery matches 3.. run tellraw @s [{"text": "Nv 3: Prisa 30 s ", "color": "green"}, {"text": "[Usar · 3 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 3303"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_machinery matches 3.. run tellraw @s {"text": "Nv 3: ???", "color": "dark_gray"}
execute if score @s sub_machinery matches 4.. run tellraw @s [{"text": "Nv 4: Prisa 60 s ", "color": "green"}, {"text": "[Usar · 6 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 3304"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_machinery matches 4.. run tellraw @s {"text": "Nv 4: ???", "color": "dark_gray"}
execute if score @s sub_machinery matches 5.. run tellraw @s [{"text": "Nv 5: Kit mediano: redstone, pistones y tolvas ", "color": "green"}, {"text": "[Usar · 6 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 3305"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_machinery matches 5.. run tellraw @s {"text": "Nv 5: ???", "color": "dark_gray"}
execute if score @s sub_machinery matches 6.. run tellraw @s {"text": "Nv 6: Más redstone y cuarzo al picar, 10% ", "color": "green"}
execute unless score @s sub_machinery matches 6.. run tellraw @s {"text": "Nv 6: ???", "color": "dark_gray"}
execute if score @s sub_machinery matches 7.. run tellraw @s {"text": "Nv 7: Más redstone y cuarzo al picar, 15% ", "color": "green"}
execute unless score @s sub_machinery matches 7.. run tellraw @s {"text": "Nv 7: ???", "color": "dark_gray"}
execute if score @s sub_machinery matches 8.. run tellraw @s [{"text": "Nv 8: Kit grande con un ítem raro: redstone, pistones adhesivos y un diamante ", "color": "green"}, {"text": "[Usar · 12 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 3308"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_machinery matches 8.. run tellraw @s {"text": "Nv 8: ???", "color": "dark_gray"}
execute if score @s sub_machinery matches 9.. run tellraw @s [{"text": "Nv 9: Prisa y visión nocturna 120 s ", "color": "green"}, {"text": "[Usar · 12 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 3309"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_machinery matches 9.. run tellraw @s {"text": "Nv 9: ???", "color": "dark_gray"}
execute if score @s sub_machinery matches 10.. run tellraw @s [{"text": "Nv 10: Permanente +20%, efecto de 180 s y kit final de redstone y pistones ", "color": "green"}, {"text": "[Usar · 24 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 3310"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_machinery matches 10.. run tellraw @s {"text": "Nv 10: ???", "color": "dark_gray"}
