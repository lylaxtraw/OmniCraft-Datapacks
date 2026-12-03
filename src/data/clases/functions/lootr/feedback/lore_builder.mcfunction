execute if entity @s[tag=sub_lore_builder] run tellraw @s {"text":"Recompensa Lootr de lore_builder concedida.","color":"green"}
execute unless entity @s[tag=sub_lore_builder] run tellraw @s {"text":"Acceso denegado: esta recompensa requiere la subclase lore_builder.","color":"red"}
advancement revoke @s only clases:lootr/lore_builder
