execute in minecraft:overworld unless entity @e[type=minecraft:marker,tag=clases_spawn_marker,sort=nearest,limit=1] run tellraw @s {"text":"El staff aún no ha generado el spawn.","color":"red"}
scoreboard players set @s action_ok 0
scoreboard players set @s rtp_side -1
execute in minecraft:overworld if entity @e[type=minecraft:marker,tag=clases_spawn_marker,sort=nearest,limit=1] run scoreboard players set @s action_ok 0
execute if predicate clases:rtp/quarter run scoreboard players set @s rtp_side 0
execute unless score @s rtp_side matches 0 if predicate clases:rtp/third run scoreboard players set @s rtp_side 1
execute unless score @s rtp_side matches 0..1 if predicate clases:rtp/half run scoreboard players set @s rtp_side 2
execute unless score @s rtp_side matches 0..2 run scoreboard players set @s rtp_side 3
execute in minecraft:overworld if entity @e[type=minecraft:marker,tag=clases_spawn_marker,sort=nearest,limit=1] if score @s rtp_side matches 0 store success score @s action_ok at @e[type=minecraft:marker,tag=clases_spawn_marker,sort=nearest,limit=1] positioned ~500500 ~ ~ run spreadplayers ~ ~ 1 350000 false @s
execute in minecraft:overworld if entity @e[type=minecraft:marker,tag=clases_spawn_marker,sort=nearest,limit=1] if score @s rtp_side matches 1 store success score @s action_ok at @e[type=minecraft:marker,tag=clases_spawn_marker,sort=nearest,limit=1] positioned ~-500500 ~ ~ run spreadplayers ~ ~ 1 350000 false @s
execute in minecraft:overworld if entity @e[type=minecraft:marker,tag=clases_spawn_marker,sort=nearest,limit=1] if score @s rtp_side matches 2 store success score @s action_ok at @e[type=minecraft:marker,tag=clases_spawn_marker,sort=nearest,limit=1] positioned ~ ~ ~500500 run spreadplayers ~ ~ 1 350000 false @s
execute in minecraft:overworld if entity @e[type=minecraft:marker,tag=clases_spawn_marker,sort=nearest,limit=1] if score @s rtp_side matches 3 store success score @s action_ok at @e[type=minecraft:marker,tag=clases_spawn_marker,sort=nearest,limit=1] positioned ~ ~ ~-500500 run spreadplayers ~ ~ 1 350000 false @s
execute in minecraft:overworld if entity @e[type=minecraft:marker,tag=clases_spawn_marker,sort=nearest,limit=1] if score @s action_ok matches 1 run tellraw @s {"text":"RTP completado: destino aleatorio dentro del radio permitido del spawn.","color":"green"}
execute in minecraft:overworld if entity @e[type=minecraft:marker,tag=clases_spawn_marker,sort=nearest,limit=1] unless score @s action_ok matches 1 run tellraw @s {"text":"RTP fallido: SpreadPlayers no encontró un destino válido. Revisa el worldborder y el log del servidor.","color":"red"}
advancement revoke @s only clases:spawn/rtp
