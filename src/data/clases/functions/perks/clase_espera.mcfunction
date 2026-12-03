scoreboard players operation @s tmp = @s cd_cls_active
scoreboard players operation @s tmp /= #60 tmp
tellraw @s [{"text":"Perk de clase en enfriamiento: faltan ","color":"red"},{"score":{"name":"@s","objective":"tmp"},"color":"yellow"},{"text":" min conectados.","color":"red"}]
