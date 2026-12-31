# Python

**Recognizing it:** `pyproject.toml`, `requirements*.txt`, `pytest.ini`, `tox.ini`, `conftest.py`. Use the project's environment (`uv.lock`, `poetry.lock`, `Pipfile`, `.venv`); do not install packages into the system Python. If the project uses `unittest.TestCase`, write that way.

## Running

```text
python -m pytest tests/test_orders.py
python -m pytest
```

`uv run pytest` with uv, `poetry run pytest` with Poetry, `python manage.py test` with Django, depending on the project.

## Coverage

```text
python -m pytest --cov=<package> --cov-report=xml:<empty folder>/coverage.xml
python -m coverage run --source=<package> -m pytest
python -m coverage xml -o <empty folder>/coverage.xml
```

The first needs `pytest-cov`, the others `coverage`. Without `--source` / `--cov`, files that are never imported are not counted.

## Framework

| Type | Approach |
|---|---|
| Django | `SimpleTestCase` or plain pytest for logic without a database. `TestCase` and `django_db` create a test database; ask first |
| FastAPI | Services directly; for endpoints `TestClient` and `dependency_overrides`, cleaned up at the end |
| Flask | Test logic separately from the view; `app.test_client()` if needed |

## Pitfalls

- The `patch` target is the module where the object is **used**, not where it is defined.
- Give mocks a `spec` or use `create_autospec`; a wrong method name is then noticed.
- `assert mock.called_once()` does not catch errors; use `mock.assert_called_once()`.
- `tmp_path` for files, `monkeypatch` for environment variables, the project's plugin for async.
- `pytest.approx` for floating-point numbers; `Decimal` for money.

## If there is no test setup

pytest as a development dependency: `uv add --dev pytest`, `poetry add --group dev pytest`, or `python -m pip install pytest` in a virtual environment plus an entry in the requirements file.
