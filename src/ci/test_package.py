# Copyright (c) 2026 ADBC Drivers Contributors
# SPDX-License-Identifier: MIT

from adbc_driver_manager import dbapi


def test_package() -> None:
    with (
        dbapi.connect(driver="quixote", autocommit=True) as conn,
        conn.cursor() as cursor,
    ):
        cursor.execute("SELECT 1")
        assert cursor.fetchone() == (1,)
