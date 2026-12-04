execute if block ~ ~ ~ minecraft:polished_blackstone_button[powered=true] unless score #rtp_pressed hcfg matches 1 as @p[distance=..6] at @s run function clases:admin/spawn/rtp
execute if block ~ ~ ~ minecraft:polished_blackstone_button[powered=true] run scoreboard players set #rtp_pressed hcfg 1
execute unless block ~ ~ ~ minecraft:polished_blackstone_button[powered=true] run scoreboard players set #rtp_pressed hcfg 0
