execute unless dimension minecraft:overworld run tellraw @s {"text":"Debes ejecutar este comando en el Overworld.","color":"red"}
execute if dimension minecraft:overworld align xyz positioned ~0.5 ~ ~0.5 run function clases:admin/spawn/generar_overworld
