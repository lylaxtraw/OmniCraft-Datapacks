experience add @s -1 levels
scoreboard players set @s tmp3 2000
scoreboard players set @s tmp4 100
scoreboard players operation @s tmp4 += @s conv_n
scoreboard players operation @s tmp3 /= @s tmp4
scoreboard players add @s conv_n 1
execute if score @s cl_sel matches 1 run function clases:conv/dar_constructor
execute if score @s cl_sel matches 2 run function clases:conv/dar_luchador
execute if score @s cl_sel matches 3 run function clases:conv/dar_roleador
execute if score @s cl_sel matches 4 run function clases:conv/dar_tecnico
execute if score @s cl_sel matches 5 run function clases:conv/dar_casual
execute if score @s cl_sel matches 6 run function clases:conv/dar_terreneitor
scoreboard players remove @s conv_pending 1
execute if score @s conv_pending matches 1.. run function clases:conv/procesar_nivel
execute if score @s conv_pending matches 0 if score @s conv_notified matches 0 run function clases:conv/completar
