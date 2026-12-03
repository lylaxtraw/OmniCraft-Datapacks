execute if entity @s[tag=sub_storyteller] run tellraw @s {"text":"Recompensa Lootr de storyteller concedida.","color":"green"}
execute unless entity @s[tag=sub_storyteller] run tellraw @s {"text":"Acceso denegado: esta recompensa requiere la subclase storyteller.","color":"red"}
advancement revoke @s only clases:lootr/storyteller
