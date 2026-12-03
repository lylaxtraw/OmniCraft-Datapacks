scoreboard players remove @s[scores={cd_comandante_1=1..}] cd_comandante_1 1
scoreboard players remove @s[scores={cd_comandante_3=1..}] cd_comandante_3 1
scoreboard players remove @s[scores={cd_comandante_4=1..}] cd_comandante_4 1
scoreboard players remove @s[scores={cd_comandante_6=1..}] cd_comandante_6 1
scoreboard players remove @s[scores={cd_comandante_8=1..}] cd_comandante_8 1
scoreboard players remove @s[scores={cd_comandante_9=1..}] cd_comandante_9 1
scoreboard players remove @s[scores={cd_comandante_10=1..}] cd_comandante_10 1

# BEGIN generated percentage passives
execute if score @s sub_comandante matches 10..10 unless score @s apx_c4522cfa557e matches 13000 run execute if score @s apx_c4522cfa557e matches 1.. run attribute @s puffish_attributes:experience modifier remove cb7d3be7-b03d-537c-86af-787f646c0522
execute if score @s sub_comandante matches 10..10 unless score @s apx_c4522cfa557e matches 13000 run execute store success score @s tmp run attribute @s puffish_attributes:experience modifier add cb7d3be7-b03d-537c-86af-787f646c0522 "clases_comandante_0" 0.2 multiply_base
execute if score @s sub_comandante matches 10..10 unless score @s apx_c4522cfa557e matches 13000 run execute if score @s tmp matches 1 run scoreboard players set @s apx_c4522cfa557e 13000
execute unless score @s sub_comandante matches 10.. if score @s apx_c4522cfa557e matches 1.. run attribute @s puffish_attributes:experience modifier remove cb7d3be7-b03d-537c-86af-787f646c0522
execute unless score @s sub_comandante matches 10.. run scoreboard players set @s apx_c4522cfa557e 0
# END generated percentage passives
