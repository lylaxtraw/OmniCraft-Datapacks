execute if entity @s[tag=sub_healer] run tellraw @s {"text":"Recompensa Lootr de healer concedida.","color":"green"}
execute unless entity @s[tag=sub_healer] run tellraw @s {"text":"Acceso denegado: esta recompensa requiere la subclase healer.","color":"red"}
advancement revoke @s only clases:lootr/healer
