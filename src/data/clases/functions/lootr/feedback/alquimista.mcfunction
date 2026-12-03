execute if entity @s[tag=sub_alquimista] run tellraw @s {"text":"Recompensa Lootr de alquimista concedida.","color":"green"}
execute unless entity @s[tag=sub_alquimista] run tellraw @s {"text":"Acceso denegado: esta recompensa requiere la subclase alquimista.","color":"red"}
advancement revoke @s only clases:lootr/alquimista
