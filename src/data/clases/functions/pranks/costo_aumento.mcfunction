tellraw @s {"text":"Costo del aumento (entrega UNA de estas opciones al staff):","color":"gold"}
scoreboard players set #c hcfg 3
scoreboard players operation #c hcfg *= @s prank_req_m
tellraw @s [{"text":" • ","color":"gray"},{"score":{"name":"#c","objective":"hcfg"},"color":"aqua"},{"text":" stacks de hierro"}]
scoreboard players set #c hcfg 10
scoreboard players operation #c hcfg *= @s prank_req_m
tellraw @s [{"text":" • ","color":"gray"},{"score":{"name":"#c","objective":"hcfg"},"color":"aqua"},{"text":" stacks de carbón"}]
scoreboard players set #c hcfg 20
scoreboard players operation #c hcfg *= @s prank_req_m
tellraw @s [{"text":" • ","color":"gray"},{"score":{"name":"#c","objective":"hcfg"},"color":"aqua"},{"text":" stacks de redstone"}]
scoreboard players set #c hcfg 20
scoreboard players operation #c hcfg *= @s prank_req_m
tellraw @s [{"text":" • ","color":"gray"},{"score":{"name":"#c","objective":"hcfg"},"color":"aqua"},{"text":" stacks de lapislázuli"}]
scoreboard players set #c hcfg 10
scoreboard players operation #c hcfg *= @s prank_req_m
tellraw @s [{"text":" • ","color":"gray"},{"score":{"name":"#c","objective":"hcfg"},"color":"aqua"},{"text":" stacks de cuarzo"}]
scoreboard players set #c hcfg 32
scoreboard players operation #c hcfg *= @s prank_req_m
tellraw @s [{"text":" • ","color":"gray"},{"score":{"name":"#c","objective":"hcfg"},"color":"aqua"},{"text":" stacks de bloques de cobre"}]
