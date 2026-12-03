execute if entity @s[tag=sub_decorador] run tellraw @s {"text":"Recompensa Lootr de decorador concedida.","color":"green"}
execute unless entity @s[tag=sub_decorador] run tellraw @s {"text":"Acceso denegado: esta recompensa requiere la subclase decorador.","color":"red"}
advancement revoke @s only clases:lootr/decorador
