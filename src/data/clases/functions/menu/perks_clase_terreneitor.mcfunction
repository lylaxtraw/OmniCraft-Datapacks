tellraw @s {"text": "══ Perks de Terreneitor ══", "color": "gold", "bold": true}
tellraw @s [{"text": "Nivel de clase: ", "color": "aqua"}, {"score": {"name": "@s", "objective": "cl_terreneitor"}, "color": "yellow"}]
tellraw @s {"text":"[Usar Todoterreno]","color":"yellow","clickEvent":{"action":"run_command","value":"/trigger perks set 99"},"hoverEvent":{"action":"show_text","contents":"Habilidad activa de clase; enfriamiento según tu nivel"}}
tellraw @s {"text": "+1% de minado, daño, XP y velocidad por cada 10 niveles (máximo +4% a cada atributo).", "color": "gray"}
tellraw @s {"text": "[← Pestañas de perks]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 1"}, "hoverEvent": {"action": "show_text", "contents": "Volver al selector de pestañas"}}
