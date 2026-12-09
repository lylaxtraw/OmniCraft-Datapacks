scoreboard players operation @s prank_sel = @s pranks
scoreboard players remove @s prank_sel 20
scoreboard players set #first hcfg 0
execute unless score @s prank_set matches 1 run scoreboard players set #first hcfg 1
execute if score #first hcfg matches 1 run function clases:pranks/primera_eleccion
execute if score #first hcfg matches 0 run function clases:pranks/solicitar
