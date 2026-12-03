scoreboard players remove @s[scores={cd_lider_faccion_1=1..}] cd_lider_faccion_1 1
scoreboard players remove @s[scores={cd_lider_faccion_3=1..}] cd_lider_faccion_3 1
scoreboard players remove @s[scores={cd_lider_faccion_4=1..}] cd_lider_faccion_4 1
scoreboard players remove @s[scores={cd_lider_faccion_5=1..}] cd_lider_faccion_5 1
scoreboard players remove @s[scores={cd_lider_faccion_8=1..}] cd_lider_faccion_8 1
scoreboard players remove @s[scores={cd_lider_faccion_9=1..}] cd_lider_faccion_9 1
scoreboard players remove @s[scores={cd_lider_faccion_10=1..}] cd_lider_faccion_10 1

# BEGIN generated percentage passives
execute if score @s sub_lider_faccion matches 2..5 unless score @s apx_b560c660e814 matches 11500 run execute if score @s apx_b560c660e814 matches 1.. run attribute @s puffish_attributes:experience modifier remove 87e260bf-c561-5f06-9381-4168d4c28831
execute if score @s sub_lider_faccion matches 2..5 unless score @s apx_b560c660e814 matches 11500 run execute store success score @s tmp run attribute @s puffish_attributes:experience modifier add 87e260bf-c561-5f06-9381-4168d4c28831 "clases_lider_faccion_0" 0.05 multiply_base
execute if score @s sub_lider_faccion matches 2..5 unless score @s apx_b560c660e814 matches 11500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_b560c660e814 11500
execute if score @s sub_lider_faccion matches 6..6 unless score @s apx_b560c660e814 matches 13000 run execute if score @s apx_b560c660e814 matches 1.. run attribute @s puffish_attributes:experience modifier remove 87e260bf-c561-5f06-9381-4168d4c28831
execute if score @s sub_lider_faccion matches 6..6 unless score @s apx_b560c660e814 matches 13000 run execute store success score @s tmp run attribute @s puffish_attributes:experience modifier add 87e260bf-c561-5f06-9381-4168d4c28831 "clases_lider_faccion_0" 0.1 multiply_base
execute if score @s sub_lider_faccion matches 6..6 unless score @s apx_b560c660e814 matches 13000 run execute if score @s tmp matches 1 run scoreboard players set @s apx_b560c660e814 13000
execute if score @s sub_lider_faccion matches 7..9 unless score @s apx_b560c660e814 matches 14500 run execute if score @s apx_b560c660e814 matches 1.. run attribute @s puffish_attributes:experience modifier remove 87e260bf-c561-5f06-9381-4168d4c28831
execute if score @s sub_lider_faccion matches 7..9 unless score @s apx_b560c660e814 matches 14500 run execute store success score @s tmp run attribute @s puffish_attributes:experience modifier add 87e260bf-c561-5f06-9381-4168d4c28831 "clases_lider_faccion_0" 0.15 multiply_base
execute if score @s sub_lider_faccion matches 7..9 unless score @s apx_b560c660e814 matches 14500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_b560c660e814 14500
execute if score @s sub_lider_faccion matches 10..10 unless score @s apx_b560c660e814 matches 16000 run execute if score @s apx_b560c660e814 matches 1.. run attribute @s puffish_attributes:experience modifier remove 87e260bf-c561-5f06-9381-4168d4c28831
execute if score @s sub_lider_faccion matches 10..10 unless score @s apx_b560c660e814 matches 16000 run execute store success score @s tmp run attribute @s puffish_attributes:experience modifier add 87e260bf-c561-5f06-9381-4168d4c28831 "clases_lider_faccion_0" 0.2 multiply_base
execute if score @s sub_lider_faccion matches 10..10 unless score @s apx_b560c660e814 matches 16000 run execute if score @s tmp matches 1 run scoreboard players set @s apx_b560c660e814 16000
execute unless score @s sub_lider_faccion matches 2.. if score @s apx_b560c660e814 matches 1.. run attribute @s puffish_attributes:experience modifier remove 87e260bf-c561-5f06-9381-4168d4c28831
execute unless score @s sub_lider_faccion matches 2.. run scoreboard players set @s apx_b560c660e814 0
# END generated percentage passives
