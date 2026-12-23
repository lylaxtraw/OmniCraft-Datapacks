"""Regenera perks/al_reaparecer.mcfunction.

Al morir, el jugador nuevo pierde los modificadores de atributos (vida, velocidad...),
pero los marcadores ap_* (que dicen "ya aplicado") se conservan y los perks no se
reaplican. Esta funcion los pone en 0 cuando el jugador ya reaparecio, y los
perks/segundo los vuelven a aplicar.
Uso: python3 tools/gen_respawn.py && python3 tools/build.py
"""
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
FUNCS = ROOT / "src/data/clases/functions"
names = sorted({m for p in FUNCS.rglob("*.mcfunction") for m in
                re.findall(r"scoreboard objectives add (ap_[a-z0-9_]+)", p.read_text())})
lines = [
    "# Solo cuando ya reaparecio (vivo); si sigue en la pantalla de muerte, se reintenta.",
    "execute if entity @s[nbt={Health:0.0f}] run return 0",
    "scoreboard players set @s clases_muerte 0",
    *[f"scoreboard players set @s {n} 0" for n in names],
]
(FUNCS / "perks/al_reaparecer.mcfunction").write_text("\n".join(lines) + "\n")
print(len(names), "marcadores")
