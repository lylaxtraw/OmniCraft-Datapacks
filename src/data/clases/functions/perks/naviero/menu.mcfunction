tellraw @s [{"text": "── Naviero · nivel ", "color": "gold"}, {"score": {"name": "@s", "objective": "sub_naviero"}, "color": "yellow"}, {"text": " ──", "color": "gold"}]
tellraw @s {"text": "[← Pestañas de perks]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 1"}, "hoverEvent": {"action": "show_text", "contents": "Volver al selector de pestañas"}}
execute if score @s sub_naviero matches 1.. run tellraw @s {"text": "Nv 1: Respiración acuática pasiva (alternativa a segundos extra de aire) ", "color": "green"}
execute unless score @s sub_naviero matches 1.. run tellraw @s {"text": "Nv 1: ???", "color": "dark_gray"}
execute if score @s sub_naviero matches 2.. run tellraw @s [{"text": "Nv 2: Gracia del delfín 30 s ", "color": "green"}, {"text": "[Usar · 3 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 902"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_naviero matches 2.. run tellraw @s {"text": "Nv 2: ???", "color": "dark_gray"}
execute if score @s sub_naviero matches 3.. run tellraw @s [{"text": "Nv 3: Kit pequeño: tablones y kelp ", "color": "green"}, {"text": "[Usar · 3 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 903"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_naviero matches 3.. run tellraw @s {"text": "Nv 3: ???", "color": "dark_gray"}
execute if score @s sub_naviero matches 4.. run tellraw @s {"text": "Nv 4: Respiración acuática y Prisa I mientras estás bajo el agua ", "color": "green"}
execute unless score @s sub_naviero matches 4.. run tellraw @s {"text": "Nv 4: ???", "color": "dark_gray"}
execute if score @s sub_naviero matches 5.. run tellraw @s [{"text": "Nv 5: Kit mediano: barcos y tablones ", "color": "green"}, {"text": "[Usar · 6 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 905"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_naviero matches 5.. run tellraw @s {"text": "Nv 5: ???", "color": "dark_gray"}
execute if score @s sub_naviero matches 6.. run tellraw @s [{"text": "Nv 6: Respiración acuática 60 s ", "color": "green"}, {"text": "[Usar · 6 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 906"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_naviero matches 6.. run tellraw @s {"text": "Nv 6: ???", "color": "dark_gray"}
execute if score @s sub_naviero matches 7.. run tellraw @s [{"text": "Nv 7: Barco y corazón del mar como recompensa oceánica ", "color": "green"}, {"text": "[Usar · 12 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 907"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_naviero matches 7.. run tellraw @s {"text": "Nv 7: ???", "color": "dark_gray"}
execute if score @s sub_naviero matches 8.. run tellraw @s [{"text": "Nv 8: Gracia del delfín y respiración acuática 120 s ", "color": "green"}, {"text": "[Usar · 12 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 908"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_naviero matches 8.. run tellraw @s {"text": "Nv 8: ???", "color": "dark_gray"}
execute if score @s sub_naviero matches 9.. run tellraw @s {"text": "Nv 9: Respiración acuática y velocidad de nado +15%", "color": "green"}
execute unless score @s sub_naviero matches 9.. run tellraw @s {"text": "Nv 9: ???", "color": "dark_gray"}
execute if score @s sub_naviero matches 10.. run tellraw @s [{"text": "Nv 10: Velocidad de nado +20%, respiración acuática en área 180 s y kit final", "color": "green"}, {"text": "[Usar · 24 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 910"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_naviero matches 10.. run tellraw @s {"text": "Nv 10: ???", "color": "dark_gray"}
