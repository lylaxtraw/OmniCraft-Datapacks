execute if entity @s[tag=sub_mago_batalla] run tellraw @s {"text":"Recompensa Lootr de mago_batalla concedida.","color":"green"}
execute unless entity @s[tag=sub_mago_batalla] run tellraw @s {"text":"Acceso denegado: esta recompensa requiere la subclase mago_batalla.","color":"red"}
advancement revoke @s only clases:lootr/mago_batalla
