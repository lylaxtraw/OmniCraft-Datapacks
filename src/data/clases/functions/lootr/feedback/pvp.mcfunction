execute if entity @s[tag=sub_pvp] run tellraw @s {"text":"Recompensa Lootr de pvp concedida.","color":"green"}
execute unless entity @s[tag=sub_pvp] run tellraw @s {"text":"Acceso denegado: esta recompensa requiere la subclase pvp.","color":"red"}
advancement revoke @s only clases:lootr/pvp
