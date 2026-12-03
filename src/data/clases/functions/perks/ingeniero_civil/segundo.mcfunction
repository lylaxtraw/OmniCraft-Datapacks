scoreboard players remove @s[scores={cd_ingeniero_civil_2=1..}] cd_ingeniero_civil_2 1
scoreboard players remove @s[scores={cd_ingeniero_civil_3=1..}] cd_ingeniero_civil_3 1
scoreboard players remove @s[scores={cd_ingeniero_civil_4=1..}] cd_ingeniero_civil_4 1
scoreboard players remove @s[scores={cd_ingeniero_civil_5=1..}] cd_ingeniero_civil_5 1
scoreboard players remove @s[scores={cd_ingeniero_civil_7=1..}] cd_ingeniero_civil_7 1
scoreboard players remove @s[scores={cd_ingeniero_civil_9=1..}] cd_ingeniero_civil_9 1
scoreboard players remove @s[scores={cd_ingeniero_civil_10=1..}] cd_ingeniero_civil_10 1

# BEGIN generated percentage passives
execute if score @s sub_ingeniero_civil matches 1..5 unless score @s apx_057ca7b89e7e matches 11500 run execute if score @s apx_057ca7b89e7e matches 1.. run attribute @s puffish_attributes:sprinting_speed modifier remove 9fb629a0-03c2-5a3a-ab9a-dccfb6777c88
execute if score @s sub_ingeniero_civil matches 1..5 unless score @s apx_057ca7b89e7e matches 11500 run execute store success score @s tmp run attribute @s puffish_attributes:sprinting_speed modifier add 9fb629a0-03c2-5a3a-ab9a-dccfb6777c88 "clases_ingeniero_civil_0" 0.05 multiply_base
execute if score @s sub_ingeniero_civil matches 1..5 unless score @s apx_057ca7b89e7e matches 11500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_057ca7b89e7e 11500
execute if score @s sub_ingeniero_civil matches 6..7 unless score @s apx_057ca7b89e7e matches 13000 run execute if score @s apx_057ca7b89e7e matches 1.. run attribute @s puffish_attributes:sprinting_speed modifier remove 9fb629a0-03c2-5a3a-ab9a-dccfb6777c88
execute if score @s sub_ingeniero_civil matches 6..7 unless score @s apx_057ca7b89e7e matches 13000 run execute store success score @s tmp run attribute @s puffish_attributes:sprinting_speed modifier add 9fb629a0-03c2-5a3a-ab9a-dccfb6777c88 "clases_ingeniero_civil_0" 0.1 multiply_base
execute if score @s sub_ingeniero_civil matches 6..7 unless score @s apx_057ca7b89e7e matches 13000 run execute if score @s tmp matches 1 run scoreboard players set @s apx_057ca7b89e7e 13000
execute if score @s sub_ingeniero_civil matches 8..9 unless score @s apx_057ca7b89e7e matches 14500 run execute if score @s apx_057ca7b89e7e matches 1.. run attribute @s puffish_attributes:sprinting_speed modifier remove 9fb629a0-03c2-5a3a-ab9a-dccfb6777c88
execute if score @s sub_ingeniero_civil matches 8..9 unless score @s apx_057ca7b89e7e matches 14500 run execute store success score @s tmp run attribute @s puffish_attributes:sprinting_speed modifier add 9fb629a0-03c2-5a3a-ab9a-dccfb6777c88 "clases_ingeniero_civil_0" 0.15 multiply_base
execute if score @s sub_ingeniero_civil matches 8..9 unless score @s apx_057ca7b89e7e matches 14500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_057ca7b89e7e 14500
execute if score @s sub_ingeniero_civil matches 10..10 unless score @s apx_057ca7b89e7e matches 16000 run execute if score @s apx_057ca7b89e7e matches 1.. run attribute @s puffish_attributes:sprinting_speed modifier remove 9fb629a0-03c2-5a3a-ab9a-dccfb6777c88
execute if score @s sub_ingeniero_civil matches 10..10 unless score @s apx_057ca7b89e7e matches 16000 run execute store success score @s tmp run attribute @s puffish_attributes:sprinting_speed modifier add 9fb629a0-03c2-5a3a-ab9a-dccfb6777c88 "clases_ingeniero_civil_0" 0.2 multiply_base
execute if score @s sub_ingeniero_civil matches 10..10 unless score @s apx_057ca7b89e7e matches 16000 run execute if score @s tmp matches 1 run scoreboard players set @s apx_057ca7b89e7e 16000
execute unless score @s sub_ingeniero_civil matches 1.. if score @s apx_057ca7b89e7e matches 1.. run attribute @s puffish_attributes:sprinting_speed modifier remove 9fb629a0-03c2-5a3a-ab9a-dccfb6777c88
execute unless score @s sub_ingeniero_civil matches 1.. run scoreboard players set @s apx_057ca7b89e7e 0
# END generated percentage passives
