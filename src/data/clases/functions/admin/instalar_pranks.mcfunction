scoreboard objectives add prank_lvl dummy
scoreboard objectives add prank_set dummy
scoreboard objectives add prank_sel dummy
scoreboard objectives add prank_req dummy
scoreboard objectives add prank_req_to dummy
scoreboard objectives add prank_req_t dummy
scoreboard objectives add prank_req_m dummy
scoreboard objectives add prank_req_vale dummy
scoreboard objectives add prank_rid dummy
scoreboard objectives add prank_vale dummy
scoreboard objectives add prank_inm dummy
scoreboard objectives add prank_rep_n dummy
scoreboard objectives add prank_pid dummy
scoreboard objectives add prank_rep trigger
scoreboard objectives remove prank_consent
scoreboard players set #menos1 hcfg -1
execute unless score #viernes hcfg matches 0..1 run scoreboard players set #viernes hcfg 0
