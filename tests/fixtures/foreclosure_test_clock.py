"""Test-only date provider for the wrapper interview, never the shipped interview."""
from datetime import datetime as _datetime
from pathlib import Path as _Path
from zoneinfo import ZoneInfo as _ZoneInfo
from docassemble.base.util import as_datetime as _as_datetime

__all__ = ["today"]


def today(timezone=None, format=None):
    zone = timezone or "America/Chicago"
    instant = _datetime.fromisoformat(_Path("/tmp/foreclosure-config/clock.txt").read_text().strip())
    local = instant.astimezone(_ZoneInfo(zone)).replace(hour=0, minute=0, second=0, microsecond=0)
    value = _as_datetime(local, timezone=zone)
    return value.format(format) if format else value
