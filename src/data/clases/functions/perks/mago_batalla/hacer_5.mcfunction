scoreboard players set @s cd_mago_batalla_5 21600
attribute @s irons_spellbooks:mana_regen modifier remove 5c74b67b-51da-5058-80f7-004e2a41337a
attribute @s irons_spellbooks:mana_regen modifier add 5c74b67b-51da-5058-80f7-004e2a41337a "clases_mago_batalla" 0.3 multiply_base
scoreboard players set @s mregen_t 60
scoreboard players set @s mregen_a 1
title @s times 10 60 20
title @s subtitle {"text": "Regeneración de maná aumentada · cooldown 6 h", "color": "gray"}
title @s title {"text": "Perk usado", "color": "green", "bold": true}
title @s actionbar {"text":"Perk activado","color":"green"}
