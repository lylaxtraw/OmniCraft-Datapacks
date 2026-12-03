tellraw @s [{"text": "── Farmer · nivel ", "color": "gold"}, {"score": {"name": "@s", "objective": "sub_farmer"}, "color": "yellow"}, {"text": " ──", "color": "gold"}]
tellraw @s {"text": "[← Pestañas de perks]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 1"}, "hoverEvent": {"action": "show_text", "contents": "Volver al selector de pestañas"}}
execute if score @s sub_farmer matches 1.. run tellraw @s [{"text": "Nv 1: Kit pequeño: tolvas y cubos de agua ", "color": "green"}, {"text": "[Usar · 3 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 3201"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_farmer matches 1.. run tellraw @s {"text": "Nv 1: ???", "color": "dark_gray"}
execute if score @s sub_farmer matches 2.. run tellraw @s {"text": "Nv 2: Fortuna +5% (bono general de botín)", "color": "green"}
execute unless score @s sub_farmer matches 2.. run tellraw @s {"text": "Nv 2: ???", "color": "dark_gray"}
execute if score @s sub_farmer matches 3.. run tellraw @s [{"text": "Nv 3: Prisa 30 s ", "color": "green"}, {"text": "[Usar · 3 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 3203"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_farmer matches 3.. run tellraw @s {"text": "Nv 3: ???", "color": "dark_gray"}
execute if score @s sub_farmer matches 4.. run tellraw @s [{"text": "Nv 4: Resistencia al fuego 60 s (general, útil en granjas del Nether) ", "color": "green"}, {"text": "[Usar · 6 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 3204"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_farmer matches 4.. run tellraw @s {"text": "Nv 4: ???", "color": "dark_gray"}
execute if score @s sub_farmer matches 5.. run tellraw @s [{"text": "Nv 5: Kit mediano: observadores, tolvas y trampillas ", "color": "green"}, {"text": "[Usar · 6 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 3205"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_farmer matches 5.. run tellraw @s {"text": "Nv 5: ???", "color": "dark_gray"}
execute if score @s sub_farmer matches 6.. run tellraw @s {"text": "Nv 6: Fortuna +10%", "color": "green"}
execute unless score @s sub_farmer matches 6.. run tellraw @s {"text": "Nv 6: ???", "color": "dark_gray"}
execute if score @s sub_farmer matches 7.. run tellraw @s {"text": "Nv 7: Fortuna +15% y experiencia recibida +5%", "color": "green"}
execute unless score @s sub_farmer matches 7.. run tellraw @s {"text": "Nv 7: ???", "color": "dark_gray"}
execute if score @s sub_farmer matches 8.. run tellraw @s [{"text": "Nv 8: Prisa y resistencia al fuego 120 s ", "color": "green"}, {"text": "[Usar · 12 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 3208"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_farmer matches 8.. run tellraw @s {"text": "Nv 8: ???", "color": "dark_gray"}
execute if score @s sub_farmer matches 9.. run tellraw @s [{"text": "Nv 9: Kit de granja con observadores, tolvas, camas y colmena vanilla ", "color": "green"}, {"text": "[Usar · 12 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 3209"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_farmer matches 9.. run tellraw @s {"text": "Nv 9: ???", "color": "dark_gray"}
execute if score @s sub_farmer matches 10.. run tellraw @s [{"text": "Nv 10: Fortuna +20%, efecto de 180 s y kits finales", "color": "green"}, {"text": "[Usar · 24 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 3210"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_farmer matches 10.. run tellraw @s {"text": "Nv 10: ???", "color": "dark_gray"}
