import re
from pathlib import Path
M = Path(__file__).resolve().parents[1] / "src/data/clases/functions/menu"

def idxmap(owned, obj):
    m = {}
    for l in (M/owned).read_text().splitlines():
        r = re.search(r"cl_sel matches (\S+) if entity @s\[tag=sub_(\w+)\] if score @s %s matches -1 run scoreboard players set @s %s (\d+)" % (obj, obj), l)
        if r: m[(r.group(1), r.group(2))] = int(r.group(3))
    return m

def patch_nav(fn, obj, m):
    out = []
    lines = (M/fn).read_text().splitlines()
    done = False
    for l in lines:
        if "st_cur" in l: return False
        r = re.match(r"(execute if score @s cl_sel matches (\S+) )if entity @s\[tag=sub_(\w+)\]( if entity @s\[tag=sub_\w+\] if score @s %s matches -1 run .*)" % obj, l)
        if r:
            idx = m[(r.group(2), r.group(3))]
            l = f"{r.group(1)}if score @s st_cur matches {idx}{r.group(4)}"
        if l.startswith(f"execute if score @s {obj} matches ") and "openguiscreen" in l and not done:
            out.append(f"execute if score @s {obj} matches 0.. run scoreboard players operation @s st_cur = @s {obj}")
            done = True
        out.append(l)
    (M/fn).write_text("\n".join(out) + "\n")
    return True

def patch_owned(fn, obj):
    ls = (M/fn).read_text().splitlines()
    if any("st_cur" in l for l in ls): return False
    i = next(k for k, l in enumerate(ls) if f"score @s {obj} matches" in l and "openguiscreen" in l)
    ls.insert(i, f"execute if score @s {obj} matches 0.. run scoreboard players operation @s st_cur = @s {obj}")
    (M/fn).write_text("\n".join(ls) + "\n")
    return True

for obj, owned, navs in (("skilltree_next", "skilltree_owned_sub.mcfunction", ["skilltree_next.mcfunction", "skilltree_previous.mcfunction"]),
                         ("perks_next", "perks_owned_sub.mcfunction", ["perks_next.mcfunction", "perks_previous.mcfunction"])):
    m = idxmap(owned, obj)
    for n in navs: print(n, patch_nav(n, obj, m))
    print(owned, patch_owned(owned, obj))

# perks_gui_dispatch: set st_cur from the owned-sub index
pm = idxmap("perks_owned_sub.mcfunction", "perks_next")
byname = {}
for (c, n), i in pm.items(): byname[n] = i
d = M/"perks_gui_dispatch.mcfunction"
ls = d.read_text().splitlines(); out = []
for l in ls:
    out.append(l)
    r = re.match(r"execute if score @s perks matches (\d+) if entity @s\[tag=sub_(\w+)\] run openguiscreen", l)
    if r and "st_cur" not in l:
        out.insert(len(out)-1, f"execute if score @s perks matches {r.group(1)} if entity @s[tag=sub_{r.group(2)}] run scoreboard players set @s st_cur {byname[r.group(2)]}")
d.write_text("\n".join(out) + "\n")
