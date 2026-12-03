execute if entity @s[tag=op_arquitecto_medieval_constructor] run return 0
tag @s add op_arquitecto_medieval_constructor
scoreboard players add @s subs_n 1
scoreboard players operation @s tmp = @s cl_constructor
scoreboard players operation @s tmp /= #10 tmp
scoreboard players add @s tmp 1
execute unless entity @s[tag=clases_sync] if score @s subs_n > @s tmp run tag @s add deny_arquitecto_medieval_constructor
execute unless entity @s[tag=clases_sync] unless entity @s[tag=deny_arquitecto_medieval_constructor] run tellraw @s [{"text": "[Nivel] ", "color": "gold"}, {"text": "Arquitecto medieval nivel 1", "color": "yellow"}]
execute unless entity @s[tag=clases_sync] unless entity @s[tag=deny_arquitecto_medieval_constructor] run title @s times 10 50 20
execute unless entity @s[tag=clases_sync] unless entity @s[tag=deny_arquitecto_medieval_constructor] run title @s subtitle {"text": "Arquitecto medieval", "color": "aqua"}
execute unless entity @s[tag=clases_sync] unless entity @s[tag=deny_arquitecto_medieval_constructor] run title @s title {"text": "¡Nivel 1!", "color": "gold", "bold": true}
