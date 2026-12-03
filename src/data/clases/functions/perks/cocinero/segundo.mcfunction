scoreboard players remove @s[scores={cd_cocinero_1=1..}] cd_cocinero_1 1
scoreboard players remove @s[scores={cd_cocinero_2=1..}] cd_cocinero_2 1
scoreboard players remove @s[scores={cd_cocinero_4=1..}] cd_cocinero_4 1
scoreboard players remove @s[scores={cd_cocinero_6=1..}] cd_cocinero_6 1
scoreboard players remove @s[scores={cd_cocinero_8=1..}] cd_cocinero_8 1
scoreboard players remove @s[scores={cd_cocinero_9=1..}] cd_cocinero_9 1
scoreboard players remove @s[scores={cd_cocinero_10=1..}] cd_cocinero_10 1

# BEGIN generated percentage passives
execute if score @s sub_cocinero matches 3..4 unless score @s apx_f337f780b410 matches 11500 run execute if score @s apx_f337f780b410 matches 1.. run attribute @s puffish_attributes:healing modifier remove 001822ed-9997-51bc-b506-758ce226fd14
execute if score @s sub_cocinero matches 3..4 unless score @s apx_f337f780b410 matches 11500 run execute store success score @s tmp run attribute @s puffish_attributes:healing modifier add 001822ed-9997-51bc-b506-758ce226fd14 "clases_cocinero_0" 0.05 multiply_base
execute if score @s sub_cocinero matches 3..4 unless score @s apx_f337f780b410 matches 11500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_f337f780b410 11500
execute if score @s sub_cocinero matches 5..6 unless score @s apx_f337f780b410 matches 13000 run execute if score @s apx_f337f780b410 matches 1.. run attribute @s puffish_attributes:healing modifier remove 001822ed-9997-51bc-b506-758ce226fd14
execute if score @s sub_cocinero matches 5..6 unless score @s apx_f337f780b410 matches 13000 run execute store success score @s tmp run attribute @s puffish_attributes:healing modifier add 001822ed-9997-51bc-b506-758ce226fd14 "clases_cocinero_0" 0.1 multiply_base
execute if score @s sub_cocinero matches 5..6 unless score @s apx_f337f780b410 matches 13000 run execute if score @s tmp matches 1 run scoreboard players set @s apx_f337f780b410 13000
execute if score @s sub_cocinero matches 7..9 unless score @s apx_f337f780b410 matches 14500 run execute if score @s apx_f337f780b410 matches 1.. run attribute @s puffish_attributes:healing modifier remove 001822ed-9997-51bc-b506-758ce226fd14
execute if score @s sub_cocinero matches 7..9 unless score @s apx_f337f780b410 matches 14500 run execute store success score @s tmp run attribute @s puffish_attributes:healing modifier add 001822ed-9997-51bc-b506-758ce226fd14 "clases_cocinero_0" 0.15 multiply_base
execute if score @s sub_cocinero matches 7..9 unless score @s apx_f337f780b410 matches 14500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_f337f780b410 14500
execute if score @s sub_cocinero matches 10..10 unless score @s apx_f337f780b410 matches 16000 run execute if score @s apx_f337f780b410 matches 1.. run attribute @s puffish_attributes:healing modifier remove 001822ed-9997-51bc-b506-758ce226fd14
execute if score @s sub_cocinero matches 10..10 unless score @s apx_f337f780b410 matches 16000 run execute store success score @s tmp run attribute @s puffish_attributes:healing modifier add 001822ed-9997-51bc-b506-758ce226fd14 "clases_cocinero_0" 0.2 multiply_base
execute if score @s sub_cocinero matches 10..10 unless score @s apx_f337f780b410 matches 16000 run execute if score @s tmp matches 1 run scoreboard players set @s apx_f337f780b410 16000
execute unless score @s sub_cocinero matches 3.. if score @s apx_f337f780b410 matches 1.. run attribute @s puffish_attributes:healing modifier remove 001822ed-9997-51bc-b506-758ce226fd14
execute unless score @s sub_cocinero matches 3.. run scoreboard players set @s apx_f337f780b410 0
# END generated percentage passives
