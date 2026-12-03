tellraw @s [{"text": "── Minero · nivel ", "color": "gold"}, {"score": {"name": "@s", "objective": "sub_minero"}, "color": "yellow"}, {"text": " ──", "color": "gold"}]
tellraw @s {"text": "[← Pestañas de perks]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 1"}, "hoverEvent": {"action": "show_text", "contents": "Volver al selector de pestañas"}}
execute if score @s sub_minero matches 1.. run tellraw @s {"text": "Nv 1: Bono de minado +5% ", "color": "green"}
execute unless score @s sub_minero matches 1.. run tellraw @s {"text": "Nv 1: ???", "color": "dark_gray"}
execute if score @s sub_minero matches 2.. run tellraw @s [{"text": "Nv 2: Kit pequeño: antorchas y carbón ", "color": "green"}, {"text": "[Usar · 3 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 102"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_minero matches 2.. run tellraw @s {"text": "Nv 2: ???", "color": "dark_gray"}
execute if score @s sub_minero matches 3.. run tellraw @s [{"text": "Nv 3: Visión nocturna 30 s ", "color": "green"}, {"text": "[Usar · 3 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 103"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_minero matches 3.. run tellraw @s {"text": "Nv 3: ???", "color": "dark_gray"}
execute if score @s sub_minero matches 4.. run tellraw @s [{"text": "Nv 4: Prisa 60 s ", "color": "green"}, {"text": "[Usar · 6 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 104"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_minero matches 4.. run tellraw @s {"text": "Nv 4: ???", "color": "dark_gray"}
execute if score @s sub_minero matches 5.. run tellraw @s {"text": "Nv 5: Bono de minado +10% ", "color": "green"}
execute unless score @s sub_minero matches 5.. run tellraw @s {"text": "Nv 5: ???", "color": "dark_gray"}
execute if score @s sub_minero matches 6.. run tellraw @s [{"text": "Nv 6: Kit mediano: hierro y carbón ", "color": "green"}, {"text": "[Usar · 6 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 106"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_minero matches 6.. run tellraw @s {"text": "Nv 6: ???", "color": "dark_gray"}
execute if score @s sub_minero matches 7.. run tellraw @s [{"text": "Nv 7: Kit grande con un ítem raro: hierro y un diamante ", "color": "green"}, {"text": "[Usar · 12 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 107"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_minero matches 7.. run tellraw @s {"text": "Nv 7: ???", "color": "dark_gray"}
execute if score @s sub_minero matches 8.. run tellraw @s {"text": "Nv 8: Bono de minado +15% ", "color": "green"}
execute unless score @s sub_minero matches 8.. run tellraw @s {"text": "Nv 8: ???", "color": "dark_gray"}
execute if score @s sub_minero matches 9.. run tellraw @s [{"text": "Nv 9: Prisa y visión nocturna 120 s ", "color": "green"}, {"text": "[Usar · 12 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 109"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_minero matches 9.. run tellraw @s {"text": "Nv 9: ???", "color": "dark_gray"}
execute if score @s sub_minero matches 10.. run tellraw @s [{"text": "Nv 10: Bono +20%, comando de efecto de 180 s y kit final de minerales: hierro, oro, diamante, redstone y lapislázuli ", "color": "green"}, {"text": "[Usar · 24 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 110"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_minero matches 10.. run tellraw @s {"text": "Nv 10: ???", "color": "dark_gray"}
