tellraw @s [{"text": "── Aplanador · nivel ", "color": "gold"}, {"score": {"name": "@s", "objective": "sub_aplanador"}, "color": "yellow"}, {"text": " ──", "color": "gold"}]
tellraw @s {"text": "[← Pestañas de perks]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 1"}, "hoverEvent": {"action": "show_text", "contents": "Volver al selector de pestañas"}}
execute if score @s sub_aplanador matches 1.. run tellraw @s [{"text": "Nv 1: Kit pequeño: palas y bloques de relleno ", "color": "green"}, {"text": "[Usar · 3 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 701"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_aplanador matches 1.. run tellraw @s {"text": "Nv 1: ???", "color": "dark_gray"}
execute if score @s sub_aplanador matches 2.. run tellraw @s {"text": "Nv 2: 0.01% de probabilidad de obtener mineral al picar piedra o tierra", "color": "green"}
execute unless score @s sub_aplanador matches 2.. run tellraw @s {"text": "Nv 2: ???", "color": "dark_gray"}
execute if score @s sub_aplanador matches 3.. run tellraw @s [{"text": "Nv 3: Prisa 30 s ", "color": "green"}, {"text": "[Usar · 3 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 703"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_aplanador matches 3.. run tellraw @s {"text": "Nv 3: ???", "color": "dark_gray"}
execute if score @s sub_aplanador matches 4.. run tellraw @s {"text": "Nv 4: 0.1% de probabilidad de obtener mineral al picar piedra o tierra", "color": "green"}
execute unless score @s sub_aplanador matches 4.. run tellraw @s {"text": "Nv 4: ???", "color": "dark_gray"}
execute if score @s sub_aplanador matches 5.. run tellraw @s {"text": "Nv 5: +5% de velocidad de minería (pasivo)", "color": "green"}
execute unless score @s sub_aplanador matches 5.. run tellraw @s {"text": "Nv 5: ???", "color": "dark_gray"}
execute if score @s sub_aplanador matches 6.. run tellraw @s [{"text": "Nv 6: Kit mediano: palas de hierro y relleno ", "color": "green"}, {"text": "[Usar · 6 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 706"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_aplanador matches 6.. run tellraw @s {"text": "Nv 6: ???", "color": "dark_gray"}
execute if score @s sub_aplanador matches 7.. run tellraw @s {"text": "Nv 7: +10% de velocidad de minería pasiva total", "color": "green"}
execute unless score @s sub_aplanador matches 7.. run tellraw @s {"text": "Nv 7: ???", "color": "dark_gray"}
execute if score @s sub_aplanador matches 8.. run tellraw @s [{"text": "Nv 8: Kit grande con un ítem raro: pala de diamante y relleno ", "color": "green"}, {"text": "[Usar · 12 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 708"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_aplanador matches 8.. run tellraw @s {"text": "Nv 8: ???", "color": "dark_gray"}
execute if score @s sub_aplanador matches 9.. run tellraw @s {"text": "Nv 9: 0.5% de probabilidad de obtener mineral al picar piedra o tierra", "color": "green"}
execute unless score @s sub_aplanador matches 9.. run tellraw @s {"text": "Nv 9: ???", "color": "dark_gray"}
execute if score @s sub_aplanador matches 10.. run tellraw @s [{"text": "Nv 10: 1% de mineral, +20% de minería, Prisa 180 s y kit final de relleno ", "color": "green"}, {"text": "[Usar perk · 24 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 710"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_aplanador matches 10.. run tellraw @s {"text": "Nv 10: ???", "color": "dark_gray"}
