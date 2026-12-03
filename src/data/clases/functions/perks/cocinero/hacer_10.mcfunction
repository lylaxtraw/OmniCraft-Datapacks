scoreboard players set @s cd_cocinero_10 86400
effect give @s minecraft:saturation 180 0 true
effect give @s minecraft:regeneration 180 1 true
give @s minecraft:bundle{CustomModelData:20261130,display:{Name:'{"text": "Kit final · Cocinero", "italic": false, "color": "gold"}'},Items:[{id:"minecraft:pumpkin_pie",Count:4b},{id:"minecraft:cooked_chicken",Count:8b}]}
title @s times 10 60 20
title @s subtitle {"text": "Perk final · cooldown 24 h", "color": "gray"}
title @s title {"text": "Perk usado", "color": "green", "bold": true}
title @s actionbar {"text":"Perk activado","color":"green"}
