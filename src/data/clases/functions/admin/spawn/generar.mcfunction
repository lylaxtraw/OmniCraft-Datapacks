execute unless dimension minecraft:overworld run tellraw @s {"text":"Debes ejecutar este comando en el Overworld.","color":"red"}
execute if dimension minecraft:overworld rotated ~ 0 run function clases:admin/spawn/generar_overworld
