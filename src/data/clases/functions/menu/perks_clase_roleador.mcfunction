tellraw @s {"text": "══ Perks de Roleador ══", "color": "gold", "bold": true}
tellraw @s [{"text": "Nivel de clase: ", "color": "aqua"}, {"score": {"name": "@s", "objective": "cl_roleador"}, "color": "yellow"}]
tellraw @s {"text":"[Usar Voz de la historia]","color":"yellow","clickEvent":{"action":"run_command","value":"/trigger perks set 97"},"hoverEvent":{"action":"show_text","contents":"Habilidad activa de clase; enfriamiento según tu nivel"}}
tellraw @s {"text": "+2% de XP por cada 10 niveles (máximo +8%).", "color": "gray"}
tellraw @s {"text": "[← Pestañas de perks]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 1"}, "hoverEvent": {"action": "show_text", "contents": "Volver al selector de pestañas"}}
