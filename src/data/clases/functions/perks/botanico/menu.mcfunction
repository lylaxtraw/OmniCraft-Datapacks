tellraw @s [{"text": "── Botánico · nivel ", "color": "gold"}, {"score": {"name": "@s", "objective": "sub_botanico"}, "color": "yellow"}, {"text": " ──", "color": "gold"}]
tellraw @s {"text": "[← Pestañas de perks]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 1"}, "hoverEvent": {"action": "show_text", "contents": "Volver al selector de pestañas"}}
execute if score @s sub_botanico matches 1.. run tellraw @s [{"text": "Nv 1: Caída lenta y salto mejorado 30 s ", "color": "green"}, {"text": "[Usar · 3 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 3601"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_botanico matches 1.. run tellraw @s {"text": "Nv 1: ???", "color": "dark_gray"}
execute if score @s sub_botanico matches 2.. run tellraw @s {"text": "Nv 2: Regeneración natural de vida +5% (general) ", "color": "green"}
execute unless score @s sub_botanico matches 2.. run tellraw @s {"text": "Nv 2: ???", "color": "dark_gray"}
execute if score @s sub_botanico matches 3.. run tellraw @s [{"text": "Nv 3: Kit pequeño: pétalos y flores mágicas ", "color": "green"}, {"text": "[Usar · 3 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 3603"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_botanico matches 3.. run tellraw @s {"text": "Nv 3: ???", "color": "dark_gray"}
execute if score @s sub_botanico matches 4.. run tellraw @s [{"text": "Nv 4: Kit mediano: pétalos, flores y piedra viva ", "color": "green"}, {"text": "[Usar · 6 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 3604"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_botanico matches 4.. run tellraw @s {"text": "Nv 4: ???", "color": "dark_gray"}
execute if score @s sub_botanico matches 5.. run tellraw @s [{"text": "Nv 5: Regeneración 60 s ", "color": "green"}, {"text": "[Usar · 6 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 3605"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_botanico matches 5.. run tellraw @s {"text": "Nv 5: ???", "color": "dark_gray"}
execute if score @s sub_botanico matches 6.. run tellraw @s {"text": "Nv 6: Regeneración natural de vida +10% ", "color": "green"}
execute unless score @s sub_botanico matches 6.. run tellraw @s {"text": "Nv 6: ???", "color": "dark_gray"}
execute if score @s sub_botanico matches 7.. run tellraw @s {"text": "Nv 7: Regeneración natural de vida +15% ", "color": "green"}
execute unless score @s sub_botanico matches 7.. run tellraw @s {"text": "Nv 7: ???", "color": "dark_gray"}
execute if score @s sub_botanico matches 8.. run tellraw @s [{"text": "Nv 8: Harina de hueso, azaleas y flor de esporas vanilla ", "color": "green"}, {"text": "[Usar · 12 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 3608"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_botanico matches 8.. run tellraw @s {"text": "Nv 8: ???", "color": "dark_gray"}
execute if score @s sub_botanico matches 9.. run tellraw @s [{"text": "Nv 9: Regeneración y absorción 120 s ", "color": "green"}, {"text": "[Usar · 12 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 3609"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_botanico matches 9.. run tellraw @s {"text": "Nv 9: ???", "color": "dark_gray"}
execute if score @s sub_botanico matches 10.. run tellraw @s [{"text": "Nv 10: Permanente +20%, efecto de 180 s y kit final de pétalos y flores mágicas ", "color": "green"}, {"text": "[Usar · 24 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 3610"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_botanico matches 10.. run tellraw @s {"text": "Nv 10: ???", "color": "dark_gray"}
