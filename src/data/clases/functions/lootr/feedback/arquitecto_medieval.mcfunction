execute if entity @s[tag=sub_arquitecto_medieval] run tellraw @s {"text":"Recompensa Lootr de arquitecto_medieval concedida.","color":"green"}
execute unless entity @s[tag=sub_arquitecto_medieval] run tellraw @s {"text":"Acceso denegado: esta recompensa requiere la subclase arquitecto_medieval.","color":"red"}
advancement revoke @s only clases:lootr/arquitecto_medieval
