scoreboard players remove @s[scores={cd_game_master_1=1..}] cd_game_master_1 1
scoreboard players remove @s[scores={cd_game_master_2=1..}] cd_game_master_2 1
scoreboard players remove @s[scores={cd_game_master_5=1..}] cd_game_master_5 1
scoreboard players remove @s[scores={cd_game_master_6=1..}] cd_game_master_6 1
scoreboard players remove @s[scores={cd_game_master_7=1..}] cd_game_master_7 1
scoreboard players remove @s[scores={cd_game_master_9=1..}] cd_game_master_9 1
scoreboard players remove @s[scores={cd_game_master_10=1..}] cd_game_master_10 1

# BEGIN generated percentage passives
execute if score @s sub_game_master matches 3..3 unless score @s apx_28ed7852f889 matches 11500 run execute if score @s apx_28ed7852f889 matches 1.. run attribute @s puffish_attributes:healing modifier remove e3792ae5-4b2f-51c9-8ef1-35f89eaed775
execute if score @s sub_game_master matches 3..3 unless score @s apx_28ed7852f889 matches 11500 run execute store success score @s tmp run attribute @s puffish_attributes:healing modifier add e3792ae5-4b2f-51c9-8ef1-35f89eaed775 "clases_game_master_0" 0.05 multiply_base
execute if score @s sub_game_master matches 3..3 unless score @s apx_28ed7852f889 matches 11500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_28ed7852f889 11500
execute if score @s sub_game_master matches 4..7 unless score @s apx_28ed7852f889 matches 13000 run execute if score @s apx_28ed7852f889 matches 1.. run attribute @s puffish_attributes:healing modifier remove e3792ae5-4b2f-51c9-8ef1-35f89eaed775
execute if score @s sub_game_master matches 4..7 unless score @s apx_28ed7852f889 matches 13000 run execute store success score @s tmp run attribute @s puffish_attributes:healing modifier add e3792ae5-4b2f-51c9-8ef1-35f89eaed775 "clases_game_master_0" 0.1 multiply_base
execute if score @s sub_game_master matches 4..7 unless score @s apx_28ed7852f889 matches 13000 run execute if score @s tmp matches 1 run scoreboard players set @s apx_28ed7852f889 13000
execute if score @s sub_game_master matches 8..9 unless score @s apx_28ed7852f889 matches 14500 run execute if score @s apx_28ed7852f889 matches 1.. run attribute @s puffish_attributes:healing modifier remove e3792ae5-4b2f-51c9-8ef1-35f89eaed775
execute if score @s sub_game_master matches 8..9 unless score @s apx_28ed7852f889 matches 14500 run execute store success score @s tmp run attribute @s puffish_attributes:healing modifier add e3792ae5-4b2f-51c9-8ef1-35f89eaed775 "clases_game_master_0" 0.15 multiply_base
execute if score @s sub_game_master matches 8..9 unless score @s apx_28ed7852f889 matches 14500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_28ed7852f889 14500
execute if score @s sub_game_master matches 10..10 unless score @s apx_28ed7852f889 matches 16000 run execute if score @s apx_28ed7852f889 matches 1.. run attribute @s puffish_attributes:healing modifier remove e3792ae5-4b2f-51c9-8ef1-35f89eaed775
execute if score @s sub_game_master matches 10..10 unless score @s apx_28ed7852f889 matches 16000 run execute store success score @s tmp run attribute @s puffish_attributes:healing modifier add e3792ae5-4b2f-51c9-8ef1-35f89eaed775 "clases_game_master_0" 0.2 multiply_base
execute if score @s sub_game_master matches 10..10 unless score @s apx_28ed7852f889 matches 16000 run execute if score @s tmp matches 1 run scoreboard players set @s apx_28ed7852f889 16000
execute unless score @s sub_game_master matches 3.. if score @s apx_28ed7852f889 matches 1.. run attribute @s puffish_attributes:healing modifier remove e3792ae5-4b2f-51c9-8ef1-35f89eaed775
execute unless score @s sub_game_master matches 3.. run scoreboard players set @s apx_28ed7852f889 0
# END generated percentage passives
