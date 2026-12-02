from pathlib import Path
import unittest
from datetime import datetime
from zoneinfo import ZoneInfo

import yaml
from pluggy import HookimplMarker
from docassemble.ALToolbox.business_days import is_business_day
from docassemble.base.util import as_datetime, set_language
from docassemble.base.thread_context import empty_globals, global_context
from docassemble.base.plugin_manager import pm
from test_templates import render

ROOT = Path(__file__).resolve().parents[1]
INTERVIEW = ROOT / "docassemble/ForeclosureSalePostponement/data/questions/foreclosure_sale_postponement.yml"


class StandaloneConfiguration:
    @HookimplMarker("docassemble")
    def get_configuration(self):
        # Supply server configuration, not replacement date/calendar functions.
        return {}


class FilingDates(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        # A standalone run has no request context or server locale defaults.
        configuration = StandaloneConfiguration()
        pm.register(configuration)
        cls.addClassCleanup(pm.unregister, plugin=configuration)
        cls.enterClassContext(global_context(empty_globals()))
        set_language("en")
        blocks = list(yaml.safe_load_all(INTERVIEW.read_text()))
        controller = next(block["code"] for block in blocks if block.get("mandatory") and "filing_cutoff =" in block.get("code", ""))
        # Execute the interview's calculation, including review-cycle recomputation.
        cls.calculation = compile(controller[controller.index("filing_cutoff ="):controller.index("if today() > filing_cutoff:")], str(INTERVIEW), "exec")
        cls.deadline_gate = compile(controller[controller.index("filing_cutoff ="):controller.index("deadline_notice")], str(INTERVIEW), "exec")

    def dates(self, sale, namespace=None):
        if namespace is None:
            namespace = {"is_business_day": is_business_day}
        namespace["sale_date"] = as_datetime(sale, timezone="America/Chicago")
        exec(self.calculation, namespace)
        return namespace

    def test_minnesota_weekends_holidays_and_year_boundary(self):
        for sale, cutoff, recommended in [
            ("2026-10-20", "2026-10-05", "2026-10-05"),
            ("2026-07-20", "2026-07-05", "2026-07-02"),
            ("2026-11-26", "2026-11-11", "2026-11-10"),
            ("2027-01-16", "2027-01-01", "2026-12-31"),
            # Massachusetts Patriots' Day must not affect Minnesota dates.
            ("2026-05-05", "2026-04-20", "2026-04-20"),
        ]:
            with self.subTest(sale=sale):
                result = self.dates(sale)
                self.assertEqual(result["filing_cutoff"].format("yyyy-MM-dd"), cutoff)
                self.assertEqual(result["filing_business_day"].format("yyyy-MM-dd"), recommended)
                self.assertLessEqual(result["filing_business_day"], result["filing_cutoff"])
                self.assertTrue(is_business_day(result["filing_business_day"], country="US", subdiv="MN"))

    def test_sale_date_review_recomputes_both_dates(self):
        result = self.dates("2026-07-20")
        self.dates("2026-10-20", result)
        self.assertEqual(result["filing_cutoff"].format("yyyy-MM-dd"), "2026-10-05")
        self.assertEqual(result["filing_business_day"].format("yyyy-MM-dd"), "2026-10-05")

    def test_printable_instructions_show_both_dates(self):
        result = self.dates("2026-07-20")
        text = render(ROOT / "docassemble/ForeclosureSalePostponement/data/templates/foreclosure_sale_postponement_next_steps.docx", result)
        self.assertIn("Plan to finish recording, filing, and delivery by: July 2, 2026", text)
        self.assertIn("15 days before the sale: July 5, 2026", text)
        self.assertIn("Weekends and holidays do not extend the legal cutoff", text)

    def test_resumed_state_rechecks_deadline_across_minnesota_midnight(self):
        # Controlled clock at the gate, not a change to the host/server clock.
        # UTC date stays constant; Minnesota crosses midnight in CST and CDT.
        for sale, before, after in [
            ("2026-12-16", "2026-12-02T05:59:00+00:00", "2026-12-02T06:01:00+00:00"),
            ("2027-07-16", "2027-07-02T04:59:00+00:00", "2027-07-02T05:01:00+00:00"),
        ]:
            with self.subTest(sale=sale):
                state = self.dates(sale)
                for instant, blocked in [(before, False), (after, True)]:
                    local_date = datetime.fromisoformat(instant).astimezone(ZoneInfo("America/Chicago")).date()
                    state["today"] = lambda day=local_date: as_datetime(str(day), timezone="America/Chicago")
                    if blocked:
                        with self.assertRaisesRegex(NameError, "deadline_help"):
                            exec(self.deadline_gate, state)
                    else:
                        exec(self.deadline_gate, state)


if __name__ == "__main__":
    unittest.main()
