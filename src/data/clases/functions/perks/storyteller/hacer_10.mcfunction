scoreboard players set @s cd_storyteller_10 86400
effect give @a[distance=..16] minecraft:glowing 180 0 true
effect give @a[distance=..16] minecraft:regeneration 180 1 true
give @s minecraft:bundle{CustomModelData:20261130,display:{Name:'{"text": "Kit final · Storyteller", "italic": false, "color": "gold"}'},Items:[{id:"minecraft:lantern",Count:8b},{id:"minecraft:book",Count:8b}]}
title @s times 10 60 20
title @s subtitle {"text": "Perk final · cooldown 24 h", "color": "gray"}
title @s title {"text": "Perk usado", "color": "green", "bold": true}
title @s actionbar {"text":"Perk activado","color":"green"}
