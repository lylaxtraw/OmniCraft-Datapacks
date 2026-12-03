execute if entity @s[tag=sub_builder] run tellraw @s {"text":"Recompensa Lootr de builder concedida.","color":"green"}
execute unless entity @s[tag=sub_builder] run tellraw @s {"text":"Acceso denegado: esta recompensa requiere la subclase builder.","color":"red"}
advancement revoke @s only clases:lootr/builder
