scoreboard players set @s cd_comandante_10 86400
effect give @a[distance=..16] minecraft:speed 180 1 true
effect give @a[distance=..16] minecraft:haste 180 1 true
effect give @a[distance=..16] minecraft:strength 180 1 true
give @s minecraft:bundle{CustomModelData:20261130,display:{Name:'{"text": "Kit final · Comandante", "italic": false, "color": "gold"}'},Items:[{id:"minecraft:white_banner",Count:4b},{id:"minecraft:red_banner",Count:2b},{id:"minecraft:potion",Count:1b,tag:{Potion:"minecraft:healing"}},{id:"minecraft:potion",Count:1b,tag:{Potion:"minecraft:healing"}},{id:"minecraft:potion",Count:1b,tag:{Potion:"minecraft:swiftness"}},{id:"minecraft:potion",Count:1b,tag:{Potion:"minecraft:swiftness"}},{id:"minecraft:cooked_beef",Count:8b},{id:"minecraft:bread",Count:8b}]}
title @s times 10 60 20
title @s subtitle {"text": "Perk final · cooldown 24 h", "color": "gray"}
title @s title {"text": "Perk usado", "color": "green", "bold": true}
title @s actionbar {"text":"Perk activado","color":"green"}
