execute unless entity @a[scores={prank_inm=1}] run tellraw @s {"text":"Nadie conectado tiene inmunidad activa.","color":"gray"}
execute if entity @a[scores={prank_inm=1}] run tellraw @s [{"text":"Inmunes conectados: ","color":"aqua"},{"selector":"@a[scores={prank_inm=1}]"}]
