scoreboard players set @s cd_domador_10 86400
effect give @s minecraft:speed 180 1 true
effect give @s minecraft:regeneration 180 1 true
effect give @s minecraft:strength 180 1 true
give @s minecraft:bundle{CustomModelData:20261130,display:{Name:'{"text": "Kit final · Domador de bestias", "italic": false, "color": "gold"}'},Items:[{id:"minecraft:wheat",Count:16b},{id:"minecraft:carrot",Count:16b}]}
execute at @s as @e[type=#clases:tamed_pets,distance=..12] if data entity @s Owner run effect give @s minecraft:speed 180 1 true
execute at @s as @e[type=#clases:tamed_pets,distance=..12] if data entity @s Owner run effect give @s minecraft:regeneration 180 1 true
execute at @s as @e[type=#clases:tamed_pets,distance=..12] if data entity @s Owner run effect give @s minecraft:strength 180 1 true
title @s times 10 60 20
title @s subtitle {"text": "Perk final · cooldown 24 h", "color": "gray"}
title @s title {"text": "Perk usado", "color": "green", "bold": true}
title @s actionbar {"text":"Perk activado","color":"green"}
