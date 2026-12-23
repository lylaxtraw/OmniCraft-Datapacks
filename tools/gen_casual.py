"""Regenera perks/casual/segundo.mcfunction (puntos y bonos de la clase Casual).

- Puntos: 1 por cada nivel de clase hasta 40 (casual_picks = min(cl_casual, 40)).
- Cada perk escala linealmente con los puntos que se le gasten (1..40):
  vida +2 por punto, dano/velocidad/xp +1% por punto.
Uso: python3 tools/gen_casual.py && python3 tools/build.py
"""
from pathlib import Path

MAXP = 40
OUT = Path(__file__).resolve().parents[1] / "src/data/clases/functions/perks/casual/segundo.mcfunction"
PERKS = [
    ("casual_vida", "ap_casual_vida", "minecraft:generic.max_health", "121c7cc9-1ca4-5944-afb0-bf8af8a289e5", "add", lambda n: f"{2*n}"),
    ("casual_danio", "ap_casual_danio", "minecraft:generic.attack_damage", "490e54ca-ddfe-5233-8430-e357ecd81d42", "multiply_base", lambda n: f"{n/100:g}"),
    ("casual_velocidad", "ap_casual_velocidad", "minecraft:generic.movement_speed", "c9802bb6-f68f-5a28-9762-2198356fa469", "multiply_base", lambda n: f"{n/100:g}"),
    ("casual_xp", "ap_casual_xp", "puffish_attributes:experience", "805bb7fa-4976-5c2f-a030-3dd51235df25", "multiply_base", lambda n: f"{n/100:g}"),
]
L = [
    # Sin estos valores iniciales, "casual_picks > casual_used" nunca se cumple
    # (Minecraft no compara marcadores sin valor) y el jugador no podia gastar puntos.
    "execute unless score @s cl_casual matches 0.. run scoreboard players set @s cl_casual 0",
    "execute unless score @s casual_used matches 0.. run scoreboard players set @s casual_used 0",
    "scoreboard players operation @s casual_picks = @s cl_casual",
    f"execute if score @s casual_picks matches {MAXP+1}.. run scoreboard players set @s casual_picks {MAXP}",
]
for obj, ap, attr, uuid, op, amt in PERKS:
    for n in range(1, MAXP + 1):
        cond = f"if score @s {obj} matches {n} unless score @s {ap} matches {n}"
        L.append(f"execute {cond} run attribute @s {attr} modifier remove {uuid}")
        L.append(f'execute {cond} run execute store success score @s tmp run attribute @s {attr} modifier add {uuid} "{obj}" {amt(n)} {op}')
        L.append(f"execute {cond} run execute if score @s tmp matches 1 run scoreboard players set @s {ap} {n}")
    L.append(f"execute if score @s {obj} matches {MAXP+1}.. run scoreboard players set @s {obj} {MAXP}")
    L.append(f"execute unless score @s {obj} matches 1.. run attribute @s {attr} modifier remove {uuid}")
    L.append(f"execute unless score @s {obj} matches 1.. run scoreboard players set @s {ap} 0")
OUT.write_text("\n".join(L) + "\n", encoding="utf-8")
print(len(L), "lineas")
