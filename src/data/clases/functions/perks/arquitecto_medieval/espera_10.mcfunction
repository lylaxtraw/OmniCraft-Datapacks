scoreboard players operation @s tmp = @s cd_arquitecto_medieval_10
scoreboard players operation @s tmp /= #60 tmp
title @s actionbar [{"text": "En cooldown: faltan ", "color": "red"}, {"score": {"name": "@s", "objective": "tmp"}, "color": "yellow"}, {"text": " min de conexión", "color": "red"}]
