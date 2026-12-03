tellraw @s {"text": "══ Perks de Técnico ══", "color": "gold", "bold": true}
tellraw @s [{"text": "Nivel de clase: ", "color": "aqua"}, {"score": {"name": "@s", "objective": "cl_tecnico"}, "color": "yellow"}]
tellraw @s {"text":"[Usar Ingenio técnico]","color":"yellow","clickEvent":{"action":"run_command","value":"/trigger perks set 98"},"hoverEvent":{"action":"show_text","contents":"Habilidad activa de clase; enfriamiento según tu nivel"}}
tellraw @s {"text": "+2% de velocidad de movimiento por cada 10 niveles (máximo +8%).", "color": "gray"}
tellraw @s {"text": "[← Pestañas de perks]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 1"}, "hoverEvent": {"action": "show_text", "contents": "Volver al selector de pestañas"}}
