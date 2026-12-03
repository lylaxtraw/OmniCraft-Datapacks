execute if entity @s[tag=sub_cronista] run tellraw @s {"text":"Recompensa Lootr de cronista concedida.","color":"green"}
execute unless entity @s[tag=sub_cronista] run tellraw @s {"text":"Acceso denegado: esta recompensa requiere la subclase cronista.","color":"red"}
advancement revoke @s only clases:lootr/cronista
