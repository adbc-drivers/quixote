---
# Copyright (c) 2026 ADBC Drivers Contributors
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#         http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
{}
---

{{ cross_reference|safe }}
# Quixote Driver {{ version }}

{{ heading|safe }}

This driver provides access to [Quixote][quixote], an embedded query engine for Apache Arrow and Parquet.  It is developed by Kenn Software, Inc.  The source code can be found at [Quixote](https://github.com/kenn-io/quixote/tree/main/src/adbc).  The ADBC Driver Foundry distributes precompiled binaries of the upstream sources for Linux, macOS, and Windows.

## Installation

The Quixote driver can be installed with [dbc](https://docs.columnar.tech/dbc):

```bash
dbc install quixote
```

## Connecting

To use the driver, open an in-memory database.

```python
from adbc_driver_manager import dbapi

conn = dbapi.connect(driver="quixote", autocommit=True)
```

Note: The example above is for Python using the [adbc-driver-manager](https://pypi.org/project/adbc-driver-manager) package but the process will be similar for other driver managers.

## Feature & Type Support

{{ features|safe }}

### Types

{{ types|safe }}

## Compatibility

{{ compatibility_info|safe }}

{{ footnotes|safe }}

[quixote]: https://quixote.sh/
