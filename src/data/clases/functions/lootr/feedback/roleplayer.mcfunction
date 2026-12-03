execute if entity @s[tag=sub_roleplayer] run tellraw @s {"text":"Recompensa Lootr de roleplayer concedida.","color":"green"}
execute unless entity @s[tag=sub_roleplayer] run tellraw @s {"text":"Acceso denegado: esta recompensa requiere la subclase roleplayer.","color":"red"}
advancement revoke @s only clases:lootr/roleplayer
