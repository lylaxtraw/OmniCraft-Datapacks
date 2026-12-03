execute if entity @s[tag=sub_encantador] run tellraw @s {"text":"Recompensa Lootr de encantador concedida.","color":"green"}
execute unless entity @s[tag=sub_encantador] run tellraw @s {"text":"Acceso denegado: esta recompensa requiere la subclase encantador.","color":"red"}
advancement revoke @s only clases:lootr/encantador
