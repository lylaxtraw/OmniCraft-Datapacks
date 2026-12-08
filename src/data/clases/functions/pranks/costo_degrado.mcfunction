tellraw @s {"text":"Costo del degradado (entrega UNA de estas opciones al staff):","color":"gold"}
scoreboard players set #c hcfg 64
scoreboard players operation #c hcfg *= @s prank_req_m
tellraw @s [{"text":" • ","color":"gray"},{"score":{"name":"#c","objective":"hcfg"},"color":"aqua"},{"text":" bloques de diamante"}]
scoreboard players set #c hcfg 128
scoreboard players operation #c hcfg *= @s prank_req_m
tellraw @s [{"text":" • ","color":"gray"},{"score":{"name":"#c","objective":"hcfg"},"color":"aqua"},{"text":" bloques de oro"}]
scoreboard players set #c hcfg 16
scoreboard players operation #c hcfg *= @s prank_req_m
tellraw @s [{"text":" • ","color":"gray"},{"score":{"name":"#c","objective":"hcfg"},"color":"aqua"},{"text":" bloques de netherite"}]
execute if score @s prank_req_vale matches 1 run tellraw @s {"text":"Recibirás 1 vale de inmunidad que se activa el mismo día del cambio.","color":"green"}
