execute if entity @s[tag=sub_herrero] run tellraw @s {"text":"Recompensa Lootr de herrero concedida.","color":"green"}
execute unless entity @s[tag=sub_herrero] run tellraw @s {"text":"Acceso denegado: esta recompensa requiere la subclase herrero.","color":"red"}
advancement revoke @s only clases:lootr/herrero
