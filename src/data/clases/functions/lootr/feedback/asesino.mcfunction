execute if entity @s[tag=sub_asesino] run tellraw @s {"text":"Recompensa Lootr de asesino concedida.","color":"green"}
execute unless entity @s[tag=sub_asesino] run tellraw @s {"text":"Acceso denegado: esta recompensa requiere la subclase asesino.","color":"red"}
advancement revoke @s only clases:lootr/asesino
