execute if entity @s[tag=op_cazador_jefes_terreneitor] run return 0
tag @s add op_cazador_jefes_terreneitor
scoreboard players add @s subs_n 1
scoreboard players operation @s tmp = @s cl_terreneitor
scoreboard players operation @s tmp /= #10 tmp
scoreboard players add @s tmp 1
execute unless entity @s[tag=clases_sync] if score @s subs_n > @s tmp run tag @s add deny_cazador_jefes_terreneitor
execute unless entity @s[tag=clases_sync] unless entity @s[tag=deny_cazador_jefes_terreneitor] run tellraw @s [{"text": "[Nivel] ", "color": "gold"}, {"text": "Cazador de jefes nivel 1", "color": "yellow"}]
execute unless entity @s[tag=clases_sync] unless entity @s[tag=deny_cazador_jefes_terreneitor] run title @s times 10 50 20
execute unless entity @s[tag=clases_sync] unless entity @s[tag=deny_cazador_jefes_terreneitor] run title @s subtitle {"text": "Cazador de jefes", "color": "aqua"}
execute unless entity @s[tag=clases_sync] unless entity @s[tag=deny_cazador_jefes_terreneitor] run title @s title {"text": "¡Nivel 1!", "color": "gold", "bold": true}
