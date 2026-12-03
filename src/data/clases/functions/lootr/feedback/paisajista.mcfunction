execute if entity @s[tag=sub_paisajista] run tellraw @s {"text":"Recompensa Lootr de paisajista concedida.","color":"green"}
execute unless entity @s[tag=sub_paisajista] run tellraw @s {"text":"Acceso denegado: esta recompensa requiere la subclase paisajista.","color":"red"}
advancement revoke @s only clases:lootr/paisajista
