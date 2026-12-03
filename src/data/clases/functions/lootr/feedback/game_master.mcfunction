execute if entity @s[tag=sub_game_master] run tellraw @s {"text":"Recompensa Lootr de game_master concedida.","color":"green"}
execute unless entity @s[tag=sub_game_master] run tellraw @s {"text":"Acceso denegado: esta recompensa requiere la subclase game_master.","color":"red"}
advancement revoke @s only clases:lootr/game_master
