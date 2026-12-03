execute if entity @s[tag=clases_sync] run scoreboard players set @s casual_hito_40 1
execute unless entity @s[tag=clases_sync] unless score @s casual_hito_40 matches 1 run scoreboard players add @s casual_picks 1
scoreboard players set @s casual_hito_40 1
