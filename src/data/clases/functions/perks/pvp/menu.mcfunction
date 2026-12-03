tellraw @s [{"text": "── PvP · nivel ", "color": "gold"}, {"score": {"name": "@s", "objective": "sub_pvp"}, "color": "yellow"}, {"text": " ──", "color": "gold"}]
tellraw @s {"text": "[← Pestañas de perks]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 1"}, "hoverEvent": {"action": "show_text", "contents": "Volver al selector de pestañas"}}
execute if score @s sub_pvp matches 1.. run tellraw @s {"text": "Nv 1: Daño de ataque +5% ", "color": "green"}
execute unless score @s sub_pvp matches 1.. run tellraw @s {"text": "Nv 1: ???", "color": "dark_gray"}
execute if score @s sub_pvp matches 2.. run tellraw @s [{"text": "Nv 2: Velocidad 30 s ", "color": "green"}, {"text": "[Usar · 3 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 1102"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_pvp matches 2.. run tellraw @s {"text": "Nv 2: ???", "color": "dark_gray"}
execute if score @s sub_pvp matches 3.. run tellraw @s [{"text": "Nv 3: Kit pequeño: comida de combate ", "color": "green"}, {"text": "[Usar · 3 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 1103"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_pvp matches 3.. run tellraw @s {"text": "Nv 3: ???", "color": "dark_gray"}
execute if score @s sub_pvp matches 4.. run tellraw @s [{"text": "Nv 4: Fuerza 60 s ", "color": "green"}, {"text": "[Usar · 6 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 1104"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_pvp matches 4.. run tellraw @s {"text": "Nv 4: ???", "color": "dark_gray"}
execute if score @s sub_pvp matches 5.. run tellraw @s [{"text": "Nv 5: Kit mediano: unas manzana dorada y comida de combate ", "color": "green"}, {"text": "[Usar · 6 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 1105"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_pvp matches 5.. run tellraw @s {"text": "Nv 5: ???", "color": "dark_gray"}
execute if score @s sub_pvp matches 6.. run tellraw @s {"text": "Nv 6: Daño de ataque +10% ", "color": "green"}
execute unless score @s sub_pvp matches 6.. run tellraw @s {"text": "Nv 6: ???", "color": "dark_gray"}
execute if score @s sub_pvp matches 7.. run tellraw @s [{"text": "Nv 7: Kit grande con un ítem raro: manzanas doradas y una perla de ender ", "color": "green"}, {"text": "[Usar · 12 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 1107"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_pvp matches 7.. run tellraw @s {"text": "Nv 7: ???", "color": "dark_gray"}
execute if score @s sub_pvp matches 8.. run tellraw @s {"text": "Nv 8: Daño de ataque +15% y velocidad de ataque +5% (general) ", "color": "green"}
execute unless score @s sub_pvp matches 8.. run tellraw @s {"text": "Nv 8: ???", "color": "dark_gray"}
execute if score @s sub_pvp matches 9.. run tellraw @s [{"text": "Nv 9: Fuerza y velocidad 120 s ", "color": "green"}, {"text": "[Usar · 12 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 1109"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_pvp matches 9.. run tellraw @s {"text": "Nv 9: ???", "color": "dark_gray"}
execute if score @s sub_pvp matches 10.. run tellraw @s [{"text": "Nv 10: Permanente +20%, efecto de 180 s y kit final de comida de combate y objetos de pvp ", "color": "green"}, {"text": "[Usar · 24 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 1110"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_pvp matches 10.. run tellraw @s {"text": "Nv 10: ???", "color": "dark_gray"}
