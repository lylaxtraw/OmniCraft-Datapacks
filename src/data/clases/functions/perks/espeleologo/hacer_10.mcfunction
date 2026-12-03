scoreboard players set @s cd_espeleologo_10 86400
effect give @a[distance=..16] minecraft:night_vision 180 0 true
give @s minecraft:bundle{CustomModelData:20261130,display:{Name:'{"text": "Kit final · Espeleólogo", "italic": false, "color": "gold"}'},Items:[{id:"minecraft:torch",Count:32b},{id:"minecraft:cooked_beef",Count:8b},{id:"minecraft:bread",Count:8b}]}
title @s times 10 60 20
title @s subtitle {"text": "Perk final · cooldown 24 h", "color": "gray"}
title @s title {"text": "Perk usado", "color": "green", "bold": true}
title @s actionbar {"text":"Perk activado","color":"green"}
