import json
import re
import unittest
import zipfile
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
ARCHIVE = ROOT / "custom.zip"


class DatapackArchiveTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.zip_file = zipfile.ZipFile(ARCHIVE)
        cls.names = cls.zip_file.namelist()
        cls.files = {name for name in cls.names if not name.endswith("/")}

    @classmethod
    def tearDownClass(cls):
        cls.zip_file.close()

    def test_navegacion_usa_st_cur(self):
        base = "data/clases/functions/menu/"
        for n in ("skilltree_next", "skilltree_previous", "perks_next", "perks_previous"):
            txt = self.zip_file.read(base + n + ".mcfunction").decode()
            self.assertIn("if score @s st_cur matches", txt, n)
            self.assertIn("operation @s st_cur", txt, n)

    def test_nombres_faccion_aplicados(self):
        load = self.zip_file.read("data/clases/functions/load.mcfunction").decode()
        self.assertIn("function clases:admin/faccion/aplicar_nombres", load)
        self.assertIn("objectives add st_cur", load)
        ap = self.zip_file.read("data/clases/functions/admin/faccion/aplicar_nombres.mcfunction").decode()
        self.assertIn("team modify fac_c_01 prefix", ap)

    def test_xp_sin_limite_y_casual_por_nivel(self):
        import json
        for c in ("cl_casual", "cl_constructor", "cl_luchador", "cl_roleador", "cl_tecnico", "cl_terreneitor"):
            d = json.loads(self.zip_file.read(f"data/clases/puffish_skills/categories/{c}/experience.json"))
            self.assertNotIn("level_limit", d, c)
            self.assertEqual(d["experience_per_level"]["type"], "expression", c)
        seg = self.zip_file.read("data/clases/functions/perks/casual/segundo.mcfunction").decode()
        self.assertIn("casual_picks = @s cl_casual", seg)
        self.assertIn("casual_vida matches 40 ", seg)
        self.assertNotIn("/= #10", seg)

    def test_rtp_trigger_para_todos(self):
        tick = self.zip_file.read("data/clases/functions/tick.mcfunction").decode()
        self.assertIn("scoreboard players enable @a rtp", tick)
        load = self.zip_file.read("data/clases/functions/load.mcfunction").decode()
        self.assertIn("objectives add rtp trigger", load)

    def test_only_delivery_zip_is_at_repository_root(self):
        self.assertEqual(list(ROOT.glob("*.zip")), [ARCHIVE])

    def test_archive_has_valid_crc_unique_paths_and_datapack_layout(self):
        self.assertIsNone(self.zip_file.testzip())
        self.assertEqual(len(self.names), len(set(self.names)))
        self.assertIn("pack.mcmeta", self.files)
        self.assertTrue(any(name.startswith("data/") for name in self.files))
        unexpected = sorted(
            name
            for name in self.files
            if name != "pack.mcmeta" and not name.startswith("data/")
        )
        self.assertEqual(unexpected, [])

    def test_all_json_is_valid_and_targets_minecraft_1_20_1(self):
        for name in sorted(self.files):
            if name.endswith(".json"):
                with self.subTest(path=name):
                    json.loads(self.zip_file.read(name))

        metadata = json.loads(self.zip_file.read("pack.mcmeta"))
        self.assertEqual(metadata["pack"]["pack_format"], 15)

    def test_rtp_uses_supported_random_predicates_and_four_zones(self):
        function_path = "data/clases/functions/admin/spawn/rtp.mcfunction"
        function = self.zip_file.read(function_path).decode("utf-8")
        self.assertNotIn("scoreboard players random", function)
        self.assertEqual(function.count("run spreadplayers"), 4)
        self.assertIn("positioned ~500500 ~ ~", function)
        self.assertIn("positioned ~-500500 ~ ~", function)
        self.assertIn("positioned ~ ~ ~500500", function)
        self.assertIn("positioned ~ ~ ~-500500", function)

        for name in ("quarter", "third", "half"):
            path = f"data/clases/predicates/rtp/{name}.json"
            with self.subTest(predicate=path):
                predicate = json.loads(self.zip_file.read(path))
                self.assertEqual(predicate["condition"], "minecraft:random_chance")
                self.assertGreater(predicate["chance"], 0)
                self.assertLess(predicate["chance"], 1)

    def test_internal_function_calls_resolve_to_datapack_files(self):
        call_pattern = re.compile(
            r"(?:^|\s)(?:function|schedule function)\s+"
            r"([a-z0-9_.-]+:[a-z0-9_./-]+)"
        )
        missing = []

        for name in sorted(self.files):
            if not name.endswith(".mcfunction"):
                continue
            text = self.zip_file.read(name).decode("utf-8")
            for line_number, line in enumerate(text.splitlines(), 1):
                match = call_pattern.search(line)
                if match is None:
                    continue
                namespace, path = match.group(1).split(":", 1)
                if namespace == "clases":
                    target = f"data/{namespace}/functions/{path}.mcfunction"
                    if target not in self.files:
                        missing.append(f"{name}:{line_number}: {match.group(1)}")

        self.assertEqual(missing, [])

    def test_initial_lootr_table_uses_registered_vanilla_items(self):
        path = "data/clases/loot_tables/lootr/inicio.json"
        table = json.loads(self.zip_file.read(path))
        item_names = []

        def collect_items(value):
            if isinstance(value, dict):
                if value.get("type") == "minecraft:item":
                    item_names.append(value["name"])
                for child in value.values():
                    collect_items(child)
            elif isinstance(value, list):
                for child in value:
                    collect_items(child)

        collect_items(table)
        self.assertTrue(item_names)
        self.assertTrue(all(name.startswith("minecraft:") for name in item_names))
        self.assertNotIn("irons_spellbooks:wisewood_planks", item_names)

    def test_internal_flags_do_not_appear_in_leaderboards(self):
        pattern = re.compile(r"scoreboard players (?:set|add) #\S+ (?:nivel_general|cl_\w+)\b")
        found = [
            name
            for name in sorted(self.files)
            if name.endswith(".mcfunction")
            and pattern.search(self.zip_file.read(name).decode("utf-8"))
        ]
        self.assertEqual(found, [])

    def _all_functions(self):
        return {
            name: self.zip_file.read(name).decode("utf-8")
            for name in self.files
            if name.startswith("data/clases/functions/") and name.endswith(".mcfunction")
        }

    def test_old_safe_prank_system_is_gone(self):
        functions = self._all_functions()
        for old in ("activar", "desactivar", "celebrar"):
            self.assertNotIn(f"data/clases/functions/pranks/{old}.mcfunction", functions)
        offenders = [
            name for name, text in functions.items()
            if "prank_consent" in text and not name.endswith("admin/instalar_pranks.mcfunction")
        ]
        self.assertEqual(offenders, [])

    def test_prank_function_references_resolve_and_objectives_exist(self):
        functions = self._all_functions()
        for name, text in functions.items():
            for target in re.findall(r"function clases:([\w/]+)", text):
                with self.subTest(source=name, target=target):
                    self.assertIn(f"data/clases/functions/{target}.mcfunction", functions)
        defined = set()
        for text in functions.values():
            defined.update(re.findall(r"scoreboard objectives add (\w+)", text))
        used = set()
        for name, text in functions.items():
            if "/pranks/" in name or name.endswith("tick.mcfunction"):
                used.update(re.findall(r"\bscore @s (prank_\w+)", text))
                used.update(re.findall(r"\"objective\":\"(prank_\w+)\"", text))
                used.update(re.findall(r"scores=\{(prank_\w+)=", text))
        self.assertTrue(used)
        self.assertEqual(sorted(used - defined), [])

    def test_prank_badge_teams_are_complete_and_reversible(self):
        functions = self._all_functions()
        base = "data/clases/functions/pranks/"
        created = re.findall(r"^team add (\S+)$", functions[base + "crear_teams.mcfunction"], re.M)
        self.assertEqual(len(created), 7 * 104)
        self.assertEqual(len(created), len(set(created)))
        self.assertTrue(all(len(name) <= 16 for name in created))
        for line in functions[base + "crear_teams.mcfunction"].splitlines():
            if " prefix " in line:
                prefix = json.loads(line.split(" prefix ", 1)[1])
                self.assertTrue(prefix[0]["text"].startswith("[P"))
        strip = dict(re.findall(r"team=(\S+)\] run team join (\S+) @s", functions[base + "quitar_insignia.mcfunction"]))
        self.assertEqual(len(strip), 7 * 103)
        for level in range(7):
            put = dict(re.findall(r"team=(\S*)\] run team join (\S+) @s", functions[base + f"poner_{level}.mcfunction"]))
            self.assertEqual(len(put), 104)
            for original, variant in put.items():
                self.assertIn(variant, created)
                if original:
                    self.assertEqual(strip[variant], original)

    def test_team_changes_refresh_the_prank_badge(self):
        functions = self._all_functions()
        for rel in ("afk/activar_nuevo", "afk/desactivar_activo", "admin/faccion/actualizar",
                    "reset/todo", "menu/elegir_clase_casual", "menu/elegir_clase_constructor"):
            with self.subTest(function=rel):
                self.assertIn("function clases:pranks/insignia",
                              functions[f"data/clases/functions/{rel}.mcfunction"])

    def test_prank_costs_and_friday_rule(self):
        functions = self._all_functions()
        up = functions["data/clases/functions/pranks/costo_aumento.mcfunction"]
        for base in (3, 10, 20, 20, 10, 32):
            self.assertIn(f"scoreboard players set #c hcfg {base}", up)
        down = functions["data/clases/functions/pranks/costo_degrado.mcfunction"]
        for base in (64, 128, 16):
            self.assertIn(f"scoreboard players set #c hcfg {base}", down)
        request = functions["data/clases/functions/pranks/solicitar.mcfunction"]
        self.assertIn("unless score #viernes hcfg matches 1", request)


if __name__ == "__main__":
    unittest.main()
