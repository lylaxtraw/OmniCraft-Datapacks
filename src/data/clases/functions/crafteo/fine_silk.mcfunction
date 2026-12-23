# Se ejecuta como el jugador (trigger fine_silk). Cuesta 5 stacks de hilo (320) y 4 stacks de ojos de araña (256).
execute store result score #hilo clases_t run clear @s minecraft:string 0
execute store result score #ojos clases_t run clear @s minecraft:spider_eye 0
execute if score #hilo clases_t matches 320.. if score #ojos clases_t matches 256.. run function clases:crafteo/fine_silk_dar
execute unless score #hilo clases_t matches 320.. run function clases:crafteo/fine_silk_faltan
execute if score #hilo clases_t matches 320.. unless score #ojos clases_t matches 256.. run function clases:crafteo/fine_silk_faltan
