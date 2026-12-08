scoreboard players operation @s prank_sel = @s pranks
scoreboard players remove @s prank_sel 20
execute unless score @s prank_set matches 1 run function clases:pranks/primera_eleccion
execute if score @s prank_set matches 1 run function clases:pranks/solicitar
