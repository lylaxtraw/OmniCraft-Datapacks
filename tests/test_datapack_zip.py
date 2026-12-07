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


if __name__ == "__main__":
    unittest.main()
