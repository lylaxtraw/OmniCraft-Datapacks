scoreboard players set @s conv_valid 1
execute if score @s conv_valid matches 1 if score @s conv_pending matches 1.. run function clases:conv/denegar
execute if score @s conv_valid matches 1 if score @s conv_pending matches 1.. run scoreboard players set @s conv_valid 0
execute if score @s conv_valid matches 1 if score @s conv_cd matches 1.. run function clases:conv/denegar_cooldown
execute if score @s conv_valid matches 1 if score @s conv_cd matches 1.. run scoreboard players set @s conv_valid 0
execute if score @s conv_valid matches 1 unless score @s conv_amount matches 1..1000 run function clases:conv/denegar
execute if score @s conv_valid matches 1 unless score @s conv_amount matches 1..1000 run scoreboard players set @s conv_valid 0
execute if score @s conv_valid matches 1 unless score @s cl_sel matches 1.. run function clases:conv/denegar
execute if score @s conv_valid matches 1 unless score @s cl_sel matches 1.. run scoreboard players set @s conv_valid 0
execute if score @s conv_valid matches 1 run scoreboard players add @s conv_n 0
execute if score @s conv_valid matches 1 store result score @s tmp3 run experience query @s levels
execute if score @s conv_valid matches 1 unless score @s tmp3 >= @s conv_amount run function clases:conv/denegar
execute if score @s conv_valid matches 1 unless score @s tmp3 >= @s conv_amount run scoreboard players set @s conv_valid 0
execute if score @s conv_valid matches 1 run scoreboard players operation @s conv_pending = @s conv_amount
execute if score @s conv_valid matches 1 run scoreboard players set @s conv_gained 0
execute if score @s conv_valid matches 1 run scoreboard players set @s conv_notified 0
execute if score @s conv_valid matches 1 run scoreboard players operation @s conv_cd = @s conv_amount
execute if score @s conv_valid matches 1 run scoreboard players operation @s conv_cd *= #3600 hcfg
execute if score @s conv_valid matches 1 run function clases:conv/procesar_nivel
