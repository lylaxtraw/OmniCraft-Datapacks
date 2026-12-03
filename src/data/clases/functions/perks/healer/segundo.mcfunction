scoreboard players remove @s[scores={cd_healer_1=1..}] cd_healer_1 1
scoreboard players remove @s[scores={cd_healer_2=1..}] cd_healer_2 1
scoreboard players remove @s[scores={cd_healer_5=1..}] cd_healer_5 1
scoreboard players remove @s[scores={cd_healer_6=1..}] cd_healer_6 1
scoreboard players remove @s[scores={cd_healer_7=1..}] cd_healer_7 1
scoreboard players remove @s[scores={cd_healer_9=1..}] cd_healer_9 1
scoreboard players remove @s[scores={cd_healer_10=1..}] cd_healer_10 1

# BEGIN generated percentage passives
execute if score @s sub_healer matches 3..3 unless score @s apx_2575d85cf424 matches 11500 run execute if score @s apx_2575d85cf424 matches 1.. run attribute @s puffish_attributes:healing modifier remove 99cc1417-ae35-5969-b899-bb8c19574db9
execute if score @s sub_healer matches 3..3 unless score @s apx_2575d85cf424 matches 11500 run execute store success score @s tmp run attribute @s puffish_attributes:healing modifier add 99cc1417-ae35-5969-b899-bb8c19574db9 "clases_healer_0" 0.05 multiply_base
execute if score @s sub_healer matches 3..3 unless score @s apx_2575d85cf424 matches 11500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_2575d85cf424 11500
execute if score @s sub_healer matches 4..7 unless score @s apx_2575d85cf424 matches 13000 run execute if score @s apx_2575d85cf424 matches 1.. run attribute @s puffish_attributes:healing modifier remove 99cc1417-ae35-5969-b899-bb8c19574db9
execute if score @s sub_healer matches 4..7 unless score @s apx_2575d85cf424 matches 13000 run execute store success score @s tmp run attribute @s puffish_attributes:healing modifier add 99cc1417-ae35-5969-b899-bb8c19574db9 "clases_healer_0" 0.1 multiply_base
execute if score @s sub_healer matches 4..7 unless score @s apx_2575d85cf424 matches 13000 run execute if score @s tmp matches 1 run scoreboard players set @s apx_2575d85cf424 13000
execute if score @s sub_healer matches 8..9 unless score @s apx_2575d85cf424 matches 14500 run execute if score @s apx_2575d85cf424 matches 1.. run attribute @s puffish_attributes:healing modifier remove 99cc1417-ae35-5969-b899-bb8c19574db9
execute if score @s sub_healer matches 8..9 unless score @s apx_2575d85cf424 matches 14500 run execute store success score @s tmp run attribute @s puffish_attributes:healing modifier add 99cc1417-ae35-5969-b899-bb8c19574db9 "clases_healer_0" 0.15 multiply_base
execute if score @s sub_healer matches 8..9 unless score @s apx_2575d85cf424 matches 14500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_2575d85cf424 14500
execute if score @s sub_healer matches 10..10 unless score @s apx_2575d85cf424 matches 16000 run execute if score @s apx_2575d85cf424 matches 1.. run attribute @s puffish_attributes:healing modifier remove 99cc1417-ae35-5969-b899-bb8c19574db9
execute if score @s sub_healer matches 10..10 unless score @s apx_2575d85cf424 matches 16000 run execute store success score @s tmp run attribute @s puffish_attributes:healing modifier add 99cc1417-ae35-5969-b899-bb8c19574db9 "clases_healer_0" 0.2 multiply_base
execute if score @s sub_healer matches 10..10 unless score @s apx_2575d85cf424 matches 16000 run execute if score @s tmp matches 1 run scoreboard players set @s apx_2575d85cf424 16000
execute unless score @s sub_healer matches 3.. if score @s apx_2575d85cf424 matches 1.. run attribute @s puffish_attributes:healing modifier remove 99cc1417-ae35-5969-b899-bb8c19574db9
execute unless score @s sub_healer matches 3.. run scoreboard players set @s apx_2575d85cf424 0
# END generated percentage passives
