scoreboard players set @s cd_domador_4 21600
effect give @s minecraft:regeneration 60 1 true
execute at @s as @e[type=#clases:tamed_pets,distance=..12] if data entity @s Owner run effect give @s minecraft:regeneration 60 1 true
title @s times 10 60 20
title @s subtitle {"text": "Regeneración para tus mascotas · cooldown 6 h", "color": "gray"}
title @s title {"text": "Perk usado", "color": "green", "bold": true}
title @s actionbar {"text":"Perk activado","color":"green"}
