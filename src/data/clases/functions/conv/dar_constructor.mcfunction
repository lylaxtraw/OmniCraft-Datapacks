scoreboard players operation @s tmp4 = @s tmp3
scoreboard players set @s tmp5 100
scoreboard players operation @s tmp5 += @s spb_c1
scoreboard players operation @s tmp4 *= @s tmp5
scoreboard players operation @s tmp4 /= #100 tmp
scoreboard players operation @s tmp3 = @s tmp4
scoreboard players operation @s conv_gained += @s tmp3
execute if score @s tmp3 matches 4096.. run puffish_skills experience add @s clases:cl_constructor 4096
execute if score @s tmp3 matches 4096.. run scoreboard players remove @s tmp3 4096
execute if score @s tmp3 matches 2048.. run puffish_skills experience add @s clases:cl_constructor 2048
execute if score @s tmp3 matches 2048.. run scoreboard players remove @s tmp3 2048
execute if score @s tmp3 matches 1024.. run puffish_skills experience add @s clases:cl_constructor 1024
execute if score @s tmp3 matches 1024.. run scoreboard players remove @s tmp3 1024
execute if score @s tmp3 matches 512.. run puffish_skills experience add @s clases:cl_constructor 512
execute if score @s tmp3 matches 512.. run scoreboard players remove @s tmp3 512
execute if score @s tmp3 matches 256.. run puffish_skills experience add @s clases:cl_constructor 256
execute if score @s tmp3 matches 256.. run scoreboard players remove @s tmp3 256
execute if score @s tmp3 matches 128.. run puffish_skills experience add @s clases:cl_constructor 128
execute if score @s tmp3 matches 128.. run scoreboard players remove @s tmp3 128
execute if score @s tmp3 matches 64.. run puffish_skills experience add @s clases:cl_constructor 64
execute if score @s tmp3 matches 64.. run scoreboard players remove @s tmp3 64
execute if score @s tmp3 matches 32.. run puffish_skills experience add @s clases:cl_constructor 32
execute if score @s tmp3 matches 32.. run scoreboard players remove @s tmp3 32
execute if score @s tmp3 matches 16.. run puffish_skills experience add @s clases:cl_constructor 16
execute if score @s tmp3 matches 16.. run scoreboard players remove @s tmp3 16
execute if score @s tmp3 matches 8.. run puffish_skills experience add @s clases:cl_constructor 8
execute if score @s tmp3 matches 8.. run scoreboard players remove @s tmp3 8
execute if score @s tmp3 matches 4.. run puffish_skills experience add @s clases:cl_constructor 4
execute if score @s tmp3 matches 4.. run scoreboard players remove @s tmp3 4
execute if score @s tmp3 matches 2.. run puffish_skills experience add @s clases:cl_constructor 2
execute if score @s tmp3 matches 2.. run scoreboard players remove @s tmp3 2
execute if score @s tmp3 matches 1.. run puffish_skills experience add @s clases:cl_constructor 1
execute if score @s tmp3 matches 1.. run scoreboard players remove @s tmp3 1
