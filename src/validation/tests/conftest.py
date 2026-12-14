# Copyright (c) 2026 ADBC Drivers Contributors
# SPDX-License-Identifier: MIT

import sys
from pathlib import Path

import pytest

from quixote.validation.tests import conftest as upstream
from quixote.validation.tests.conftest import (  # noqa: F401
    conn,
    conn_factory,
    db_kwargs,
    driver,
    manual_test,
    pytest_collection_modifyitems,
)


def pytest_addoption(parser: pytest.Parser) -> None:
    upstream.pytest_addoption(parser)
    # Foundry passes a version label. The submodule pins the engine under test.
    parser.addoption("--vendor-version", default="latest")


@pytest.fixture(scope="session")
def driver_path() -> str:
    ext = {"win32": "dll", "darwin": "dylib"}.get(sys.platform, "so")
    return str(
        Path(__file__).resolve().parents[2] / "build" / f"libadbc_driver_quixote.{ext}"
    )
