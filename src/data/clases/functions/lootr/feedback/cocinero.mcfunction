execute if entity @s[tag=sub_cocinero] run tellraw @s {"text":"Recompensa Lootr de cocinero concedida.","color":"green"}
execute unless entity @s[tag=sub_cocinero] run tellraw @s {"text":"Acceso denegado: esta recompensa requiere la subclase cocinero.","color":"red"}
advancement revoke @s only clases:lootr/cocinero
