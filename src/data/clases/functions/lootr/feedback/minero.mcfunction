execute if entity @s[tag=sub_minero] run tellraw @s {"text":"Recompensa Lootr de minero concedida.","color":"green"}
execute unless entity @s[tag=sub_minero] run tellraw @s {"text":"Acceso denegado: esta recompensa requiere la subclase minero.","color":"red"}
advancement revoke @s only clases:lootr/minero
