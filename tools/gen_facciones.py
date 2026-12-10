"""Aplica los nombres de tools/facciones.json a los equipos de faccion.

1) reescribe el [nombre] en admin/faccion/crear_teams.mcfunction
2) regenera pranks (heredan el prefijo) llamando a gen_pranks
3) genera admin/faccion/aplicar_nombres.mcfunction, que load.mcfunction ejecuta
   automaticamente cuando cambia la lista de nombres (sin /reload manual extra).
Uso:  python3 tools/gen_facciones.py   y luego   python3 tools/build.py
"""
import json, re, zlib
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
FUNC = ROOT / "src/data/clases/functions"
names = json.loads((ROOT / "tools/facciones.json").read_text(encoding="utf-8"))["nombres"]
for k, v in names.items():
    assert 1 <= len(v) <= 16 and '"' not in v and "\\" not in v, f"nombre invalido {k}: {v!r}"
assert sorted(names) == [f"{i:02}" for i in range(1, 17)]

ct = FUNC / "admin/faccion/crear_teams.mcfunction"
out = []
for l in ct.read_text(encoding="utf-8").splitlines():
    m = re.match(r"(team modify fac_[clrtsx]_(\d\d) prefix \{\"text\": ?\")\[[^\]]*\]", l)
    if m:
        l = l.replace(m.group(0), f"{m.group(1)}[{names[m.group(2)]}]", 1)
    out.append(l)
ct.write_text("\n".join(out) + "\n", encoding="utf-8")

import importlib.util
spec = importlib.util.spec_from_file_location("gen_pranks", ROOT / "tools/gen_pranks.py")
gp = importlib.util.module_from_spec(spec); spec.loader.exec_module(gp); gp.main()

ver = zlib.crc32(json.dumps(names, sort_keys=True, ensure_ascii=False).encode()) % 2000000000 + 1
apply = []
for f in (ct, FUNC / "pranks/crear_teams.mcfunction"):
    for l in f.read_text(encoding="utf-8").splitlines():
        if re.match(r"team modify (fac_[clrtsx]_\d\d|p\d+f_[clrtsx]_\d\d) prefix ", l):
            apply.append(l)
apply.append(f"scoreboard players set #names_ver hcfg {ver}")
apply.append('tellraw @a[tag=clases_staff] {"text":"[Facciones] Nombres de faccion actualizados.","color":"green"}')
(FUNC / "admin/faccion/aplicar_nombres.mcfunction").write_text("\n".join(apply) + "\n", encoding="utf-8")

ld = FUNC / "load.mcfunction"
t = ld.read_text(encoding="utf-8")
hook = f"execute unless score #names_ver hcfg matches {ver} run function clases:admin/faccion/aplicar_nombres"
if "#names_ver" in t:
    t = re.sub(r"execute unless score #names_ver hcfg matches \d+ run function clases:admin/faccion/aplicar_nombres", hook, t)
else:
    t = t.rstrip("\n") + "\n" + hook + "\n"
if "objectives add st_cur" not in t:
    t = t.rstrip("\n") + "\nscoreboard objectives add st_cur dummy\n"
ld.write_text(t, encoding="utf-8")
print("nombres aplicados, version", ver, "-", len(apply) - 2, "prefijos")
