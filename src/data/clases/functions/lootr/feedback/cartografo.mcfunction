execute if entity @s[tag=sub_cartografo] run tellraw @s {"text":"Recompensa Lootr de cartografo concedida.","color":"green"}
execute unless entity @s[tag=sub_cartografo] run tellraw @s {"text":"Acceso denegado: esta recompensa requiere la subclase cartografo.","color":"red"}
advancement revoke @s only clases:lootr/cartografo
