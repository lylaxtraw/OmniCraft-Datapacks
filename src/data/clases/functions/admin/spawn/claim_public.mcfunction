scoreboard players set #claim_created hcfg 0
execute if score #spawn_claim_done spawn_claim_done matches 1 run tellraw @s {"text":"El claim público del spawn ya fue generado.","color":"yellow"}
execute unless score #spawn_claim_done spawn_claim_done matches 1 store success score #claim_created spawn_claim_done run oclaims server claim from-block-pos ~-1000 ~-1000 to-block-pos ~1000 ~1000
execute if score #claim_created spawn_claim_done matches 1 run scoreboard players set #spawn_claim_done spawn_claim_done 1
execute if score #claim_created spawn_claim_done matches 1 run tellraw @s {"text":"Claim del servidor creado alrededor del spawn. Para acceso público, configura OPAC Server claim > Full access = Every (E).","color":"green"}
execute unless score #spawn_claim_done spawn_claim_done matches 1 run tellraw @s {"text":"No se pudo crear el claim. Revisa permisos de OPAC y maxSingleClaimActionSize >= 16000; no se marcó como creado.","color":"red"}
