tellraw @s [{"text": "── Lore builder · nivel ", "color": "gold"}, {"score": {"name": "@s", "objective": "sub_lore_builder"}, "color": "yellow"}, {"text": " ──", "color": "gold"}]
tellraw @s {"text": "[← Pestañas de perks]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 1"}, "hoverEvent": {"action": "show_text", "contents": "Volver al selector de pestañas"}}
execute if score @s sub_lore_builder matches 1.. run tellraw @s {"text": "Nv 1: Suerte +5% ", "color": "green"}
execute unless score @s sub_lore_builder matches 1.. run tellraw @s {"text": "Nv 1: ???", "color": "dark_gray"}
execute if score @s sub_lore_builder matches 2.. run tellraw @s [{"text": "Nv 2: Kit pequeño: libros en blanco y papel ", "color": "green"}, {"text": "[Usar · 3 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 2202"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_lore_builder matches 2.. run tellraw @s {"text": "Nv 2: ???", "color": "dark_gray"}
execute if score @s sub_lore_builder matches 3.. run tellraw @s [{"text": "Nv 3: Visión nocturna 30 s ", "color": "green"}, {"text": "[Usar · 3 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 2203"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_lore_builder matches 3.. run tellraw @s {"text": "Nv 3: ???", "color": "dark_gray"}
execute if score @s sub_lore_builder matches 4.. run tellraw @s [{"text": "Nv 4: Velocidad 60 s ", "color": "green"}, {"text": "[Usar · 6 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 2204"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_lore_builder matches 4.. run tellraw @s {"text": "Nv 4: ???", "color": "dark_gray"}
execute if score @s sub_lore_builder matches 5.. run tellraw @s [{"text": "Nv 5: Kit mediano: libros, papel y estanterías ", "color": "green"}, {"text": "[Usar · 6 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 2205"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_lore_builder matches 5.. run tellraw @s {"text": "Nv 5: ???", "color": "dark_gray"}
execute if score @s sub_lore_builder matches 6.. run tellraw @s {"text": "Nv 6: Suerte +10% (general) ", "color": "green"}
execute unless score @s sub_lore_builder matches 6.. run tellraw @s {"text": "Nv 6: ???", "color": "dark_gray"}
execute if score @s sub_lore_builder matches 7.. run tellraw @s [{"text": "Nv 7: Kit grande con un ítem raro: libros y un mapa de exploración ", "color": "green"}, {"text": "[Usar · 12 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 2207"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_lore_builder matches 7.. run tellraw @s {"text": "Nv 7: ???", "color": "dark_gray"}
execute if score @s sub_lore_builder matches 8.. run tellraw @s {"text": "Nv 8: Fortuna +15% y experiencia general +5% (no solo al explorar)", "color": "green"}
execute unless score @s sub_lore_builder matches 8.. run tellraw @s {"text": "Nv 8: ???", "color": "dark_gray"}
execute if score @s sub_lore_builder matches 9.. run tellraw @s [{"text": "Nv 9: Visión nocturna y velocidad 120 s ", "color": "green"}, {"text": "[Usar · 12 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 2209"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_lore_builder matches 9.. run tellraw @s {"text": "Nv 9: ???", "color": "dark_gray"}
execute if score @s sub_lore_builder matches 10.. run tellraw @s [{"text": "Nv 10: Fortuna +20% y experiencia general +5%", "color": "green"}, {"text": "[Usar · 24 h]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 2210"}, "hoverEvent": {"action": "show_text", "contents": "Cooldown: cuenta solo tiempo conectado"}}]
execute unless score @s sub_lore_builder matches 10.. run tellraw @s {"text": "Nv 10: ???", "color": "dark_gray"}
