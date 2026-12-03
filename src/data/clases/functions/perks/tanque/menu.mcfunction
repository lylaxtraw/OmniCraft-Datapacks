tellraw @s [{"text": "── Tanque · nivel ", "color": "gold"}, {"score": {"name": "@s", "objective": "sub_tanque"}, "color": "yellow"}, {"text": " ──", "color": "gold"}]
tellraw @s {"text": "[← Pestañas de perks]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 1"}, "hoverEvent": {"action": "show_text", "contents": "Volver al selector de pestañas"}}
execute if score @s sub_tanque matches 1.. run tellraw @s {"text": "Nv 1: 1 corazón extra de vida ", "color": "green"}
execute unless score @s sub_tanque matches 1.. run tellraw @s {"text": "Nv 1: ???", "color": "dark_gray"}
execute if score @s sub_tanque matches 2.. run tellraw @s [{"text": "Nv 2: Kit pequeño: comida de combate ", "color": "green"}, {"text": "[Usar · 3 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 1302"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_tanque matches 2.. run tellraw @s {"text": "Nv 2: ???", "color": "dark_gray"}
execute if score @s sub_tanque matches 3.. run tellraw @s [{"text": "Nv 3: Resistencia 30 s ", "color": "green"}, {"text": "[Usar · 3 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 1303"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_tanque matches 3.. run tellraw @s {"text": "Nv 3: ???", "color": "dark_gray"}
execute if score @s sub_tanque matches 4.. run tellraw @s [{"text": "Nv 4: Resistencia 60 s ", "color": "green"}, {"text": "[Usar · 6 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 1304"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_tanque matches 4.. run tellraw @s {"text": "Nv 4: ???", "color": "dark_gray"}
execute if score @s sub_tanque matches 5.. run tellraw @s {"text": "Nv 5: 2 corazones extra y resistencia al empuje +10% (general) ", "color": "green"}
execute unless score @s sub_tanque matches 5.. run tellraw @s {"text": "Nv 5: ???", "color": "dark_gray"}
execute if score @s sub_tanque matches 6.. run tellraw @s [{"text": "Nv 6: Kit mediano: una manzana dorada y comida de combate ", "color": "green"}, {"text": "[Usar · 6 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 1306"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_tanque matches 6.. run tellraw @s {"text": "Nv 6: ???", "color": "dark_gray"}
execute if score @s sub_tanque matches 7.. run tellraw @s [{"text": "Nv 7: Kit grande con un ítem raro: manzanas doradas y un escudo ", "color": "green"}, {"text": "[Usar · 12 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 1307"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_tanque matches 7.. run tellraw @s {"text": "Nv 7: ???", "color": "dark_gray"}
execute if score @s sub_tanque matches 8.. run tellraw @s [{"text": "Nv 8: Resistencia y absorción 120 s ", "color": "green"}, {"text": "[Usar · 12 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 1308"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_tanque matches 8.. run tellraw @s {"text": "Nv 8: ???", "color": "dark_gray"}
execute if score @s sub_tanque matches 9.. run tellraw @s {"text": "Nv 9: 3 corazones extra de vida ", "color": "green"}
execute unless score @s sub_tanque matches 9.. run tellraw @s {"text": "Nv 9: ???", "color": "dark_gray"}
execute if score @s sub_tanque matches 10.. run tellraw @s [{"text": "Nv 10: 4 corazones extra, resistencia en área para aliados 180 s y kit final de comida y manzanas doradas ", "color": "green"}, {"text": "[Usar · 24 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 1310"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_tanque matches 10.. run tellraw @s {"text": "Nv 10: ???", "color": "dark_gray"}
