"""Genera las pantallas FancyMenu del sistema de pranks.

Uso (despues de generate_gui.py, desde la misma carpeta):
    python3 generate_gui_pranks.py
Reutiliza las funciones de generate_gui.py y agrega/sobrescribe solo las
pantallas clases_pranks*. Lee las descripciones desde custom.zip.
"""
from __future__ import annotations

import importlib.util
import re
import sys
from pathlib import Path
from zipfile import ZipFile


def load_generate_gui():
    """Carga generate_gui.py estes donde estes (tools/ o junto a el)."""
    here = Path(__file__).resolve().parent
    candidates = [here / "generate_gui.py",
                  here.parent / "dev/Pruebas/FancyMenu/generate_gui.py",
                  here / "dev/Pruebas/FancyMenu/generate_gui.py"]
    path = next((p for p in candidates if p.is_file()), None)
    if path is None:
        sys.exit("No encuentro generate_gui.py; busque en: " + ", ".join(map(str, candidates)))
    sys.path.insert(0, str(path.parent))
    spec = importlib.util.spec_from_file_location("generate_gui", path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module, path


g, GUI_PATH = load_generate_gui()
# generate_gui.py busca custom.zip dentro de dev/; en el repo esta en la raiz.
for _parent in GUI_PATH.parents:
    if (_parent / "custom.zip").is_file() and not g.DATAPACK.is_file():
        g.DATAPACK = _parent / "custom.zip"
        break

COLORS = ["b", "a", "e", "6", "c", "4", "5"]
NAMES = ["Neutro", "Intento de Guerrero", "Miedoso Valiente", "Medio Promedio",
         "Pain Enjoyer", "Masoquista Chad", "Nah', I'd win"]


def screens():
    s = [("clases_pranks", "Pranks"), ("clases_pranks_niveles", "Pranks - elegir nivel"),
         ("clases_pranks_costos", "Pranks - costos"),
         ("clases_pranks_estado_sin", "Pranks - sin solicitud"),
         ("clases_pranks_estado_pendiente", "Pranks - solicitud pendiente"),
         ("clases_pranks_estado_programada", "Pranks - cambio programado"),
         ("clases_pranks_inmunidad", "Pranks - inmunidad"),
         ("clases_pranks_staff", "Pranks (staff)")]
    for n in range(7):
        s.append((f"clases_pranks_info_{n}", f"Pranks - nivel {n}"))
        s.append((f"clases_pranks_mi_{n}", f"Pranks - mi nivel {n}"))
    return s


def main():
    if not g.DATAPACK.is_file():
        sys.exit(f"No encuentro el datapack: {g.DATAPACK}")
    if not g.TEMPLATE.is_file():
        sys.exit(f"No encuentro la plantilla de FancyMenu: {g.TEMPLATE}\n"
                 "Ajusta INSTANCE/TEMPLATE en generate_gui.py a la ruta real de tu instancia.")
    template_text = g.TEMPLATE.read_text(encoding="utf-8")
    button_template = next(m.group(0) for m in re.finditer(r"(?ms)^element \{\n.*?^\}", template_text)
                           if re.search(r"(?m)^\s+element_type = custom_button$", m.group(0)))
    base, _ = re.subn(r"(?ms)^element \{\n.*?^\}\n*", "", template_text)
    base = base.rstrip()
    base = re.sub(r"(?m)^(\s+)apply_vanilla_background_blur = .*$", r"\1apply_vanilla_background_blur = true", base, count=1)
    base = re.sub(r"(?ms)^(?:menu_background|decoration_overlay) \{\n.*?^\}\n*", "", base).rstrip()

    with ZipFile(g.DATAPACK) as z:
        desc = []
        for n in range(7):
            lines = g.read_menu_text(z, f"data/clases/functions/pranks/desc_{n}.mcfunction").split("\n")
            desc.append(lines[1] if len(lines) > 1 else "")

    btn = lambda label, cmd, x, y, w=190, h=22, sc=0.72: g.make_button(button_template, label, cmd, x, y, w, h, sc, close_before=True)
    txt = g.make_text
    back = lambda: btn("§7Volver", "/trigger pranks set 1", 0, 130, 160, 20)

    layouts = {}
    layouts["clases_pranks"] = [
        txt("## §dPranks%n%Elige tu nivel, consulta tu solicitud, reporta a quien no respete los niveles o declara tu inmunidad.", 0, -160, 640, 70),
        btn("§bMi nivel", "/trigger pranks set 2", -110, -60), btn("§aElegir / cambiar nivel", "/trigger pranks set 3", 110, -60),
        btn("§eMi solicitud", "/trigger pranks set 4", -110, -28), btn("§6Costos de cambio", "/trigger pranks set 8", 110, -28),
        btn("§cReportar jugador", "/trigger pranks set 6", -110, 4), btn("§3Declarar inmunidad", "/trigger pranks set 7", 110, 4),
        btn("§7Menú de chat", "/trigger pranks set 99", -110, 40, 170, 20), btn("§8Staff", "/trigger pranks set 90", 110, 40, 170, 20),
        btn("§7Volver al progreso", "/trigger skilltree set 1", 0, 80, 180, 20),
    ]
    el = [txt("## Elige tu nivel de prank%n%Consulta cada nivel antes de elegir. La primera elección no tiene costo; los cambios posteriores los gestiona el staff.", 0, -175, 680, 80)]
    for n in range(7):
        row, col = divmod(n, 2)
        el.append(btn(f"§{COLORS[n]}P{n} {NAMES[n]}", f"/trigger pranks set {10 + n}", -115 if col == 0 else 115, -60 + row * 30, 210, 22, 0.72))
    el.append(back())
    layouts["clases_pranks_niveles"] = el
    layouts["clases_pranks_costos"] = [
        txt("## Costos de cambio%n%**Aumentar (solo viernes)**, por nivel que subes, UNA opción: 3 stacks de hierro, 10 de carbón, 20 de redstone, 20 de lapislázuli, 10 de cuarzo o 32 de bloques de cobre.%n%**Bajar desde P5**, por nivel que bajas, UNA opción: 64 bloques de diamante, 128 de oro o 16 de netherite (P5→P1 = x4) y recibes 1 vale de inmunidad.", 0, -150, 660, 150),
        btn("§eVer en el chat", "/trigger pranks set 9", 0, 40, 180, 20), back()]
    layouts["clases_pranks_estado_sin"] = [
        txt("## Sin solicitudes%n%No tienes ningún cambio de nivel en curso.", 0, -90, 600, 70),
        btn("§aElegir / cambiar nivel", "/trigger pranks set 3", 0, 10, 200), back()]
    layouts["clases_pranks_estado_pendiente"] = [
        txt("## Solicitud enviada%n%El staff aún debe definir dónde y cuándo entregar el pago. Cuando lo haga, esta pantalla se actualizará y recibirás un aviso.", 0, -100, 640, 90),
        btn("§eVer detalles en el chat", "/trigger pranks set 4", 0, 10, 220), btn("§cCancelar solicitud", "/trigger pranks set 5", 0, 42, 220), back()]
    layouts["clases_pranks_estado_programada"] = [
        txt("## Cambio programado%n%El staff definió dónde y cuándo. Los detalles exactos (lugar, fecha y costo) están en el chat; pulsa el botón para volver a verlos.", 0, -100, 640, 90),
        btn("§aVer lugar y hora", "/trigger pranks set 4", 0, 10, 220), btn("§cCancelar solicitud", "/trigger pranks set 5", 0, 42, 220), back()]
    layouts["clases_pranks_inmunidad"] = [
        txt("## Inmunidad activada%n%Tu inmunidad de prank está activa hasta que el staff la cierre. Se avisó a todo el servidor.", 0, -80, 620, 70), back()]
    layouts["clases_pranks_staff"] = [txt("## Pranks (staff)%n%Programar: /data modify storage clases:pranks tmp set value {donde:\"...\",cuando:\"...\"} y luego /execute as <jugador> run function clases:admin/pranks/programar. Tras el pago: .../aplicar.", 0, -160, 700, 90)]
    for i, (label, cmd) in enumerate([("§6Solicitudes", "/function clases:admin/pranks/solicitudes"), ("§cReportes", "/function clases:admin/pranks/reportes"),
                                      ("§bInmunes", "/function clases:admin/pranks/inmunes"), ("§aViernes ON", "/function clases:admin/pranks/viernes_on"),
                                      ("§7Viernes OFF", "/function clases:admin/pranks/viernes_off"), ("§3Cerrar inmunidades", "/function clases:admin/pranks/cerrar_inmunidades")]):
        row, col = divmod(i, 2)
        layouts["clases_pranks_staff"].append(btn(label, cmd, -115 if col == 0 else 115, -50 + row * 30, 210, 22))
    layouts["clases_pranks_staff"].append(back())
    for n in range(7):
        c, name = COLORS[n], NAMES[n]
        layouts[f"clases_pranks_info_{n}"] = [
            txt(f"## §{c}P{n} - {name}%n%%n%{desc[n]}", 0, -165, 640, 170),
            btn("§aElegir / solicitar este nivel", f"/trigger pranks set {20 + n}", 0, 40, 240),
            btn("§7Volver a los niveles", "/trigger pranks set 3", 0, 72, 200)]
        layouts[f"clases_pranks_mi_{n}"] = [
            txt(f"## §{c}Tu nivel: P{n} - {name}%n%%n%{desc[n]}", 0, -165, 640, 170),
            btn("§aCambiar de nivel", "/trigger pranks set 3", -110, 40), btn("§eMi solicitud", "/trigger pranks set 4", 110, 40), back()]

    cfg = g.OUTPUT / "custom_gui_screens.txt"
    existing = cfg.read_text(encoding="utf-8") if cfg.exists() else "type = custom_gui_screens\n\noverridden_screens {\n}\n\n"
    found = re.search(r"custom_gui \{\n([ \t]+)identifier", existing)
    ind = found.group(1) if found else "    "
    add = []
    for sid, title in screens():
        if not re.search(rf"identifier = {re.escape(sid)}\s*$", existing, re.M):
            fields = [("identifier", sid), ("title", title), ("allow_esc", "true"), ("transparent_world_background", "true"),
                      ("transparent_world_background_overlay", "false"), ("pause_game", "true"), ("popup_mode", "true"),
                      ("popup_mode_background_overlay", "false")]
            add.append("custom_gui {\n" + "".join(f"{ind}{k} = {v}\n" for k, v in fields) + "}\n")
    cfg.write_text(existing.rstrip("\n") + "\n\n" + "\n".join(add), encoding="utf-8")

    g.CUSTOMIZATION.mkdir(parents=True, exist_ok=True)
    for sid, _ in screens():
        layout = g.clone_ids(base)
        layout, c = re.subn(r"(?m)^(\s+)identifier = .*$", lambda m: f"{m.group(1)}identifier = {sid}", layout, count=1)
        assert c == 1, sid
        (g.CUSTOMIZATION / f"{sid}_layout.txt").write_text(layout + "\n\n" + "\n".join(layouts[sid]), encoding="utf-8")
    print(f"Generadas {len(screens())} pantallas de pranks ({len(add)} nuevas en custom_gui_screens.txt).")


if __name__ == "__main__":
    main()