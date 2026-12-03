scoreboard players set @s action_ok 0
execute if block ^ ^ ^2 minecraft:air store success score @s action_ok run setblock ^ ^ ^2 lootr:lootr_chest replace
execute if score @s action_ok matches 1 run data merge block ^ ^ ^2 {LootTable:"clases:lootr/arquitecto_medieval"}
execute if score @s action_ok matches 1 run tellraw @s {"text":"Cofre Lootr de arquitecto_medieval colocado delante de ti.","color":"green"}
execute unless score @s action_ok matches 1 run tellraw @s {"text":"No se colocó el cofre: el bloque a dos espacios delante de ti no es aire.","color":"red"}
