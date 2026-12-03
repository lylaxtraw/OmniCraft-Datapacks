execute if entity @s[tag=sub_ingeniero_civil] run tellraw @s {"text":"Recompensa Lootr de ingeniero_civil concedida.","color":"green"}
execute unless entity @s[tag=sub_ingeniero_civil] run tellraw @s {"text":"Acceso denegado: esta recompensa requiere la subclase ingeniero_civil.","color":"red"}
advancement revoke @s only clases:lootr/ingeniero_civil
