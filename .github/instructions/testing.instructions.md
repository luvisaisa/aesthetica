---
applyTo: "tests/**/*.py,**/*_test.py,**/test_*.py"
---

# Test Review Instructions

## Structure
- Follow AAA pattern: Arrange, Act, Assert -- separated by blank lines
- One logical assertion per test (multiple asserts OK if testing same behavior)
- Test names describe the scenario: `test_<what>_<condition>_<expected>`
- Use pytest fixtures, not setUp/tearDown methods

Bad:
```python
def test_user():
    u = create_user("alice")
    assert u.name == "alice"
    assert u.id > 0
    delete_user(u.id)
    assert get_user(u.id) is None
```

Good:
```python
def test_create_user_returns_valid_id(db_session):
    user = create_user("alice")
    assert user.id > 0

def test_delete_user_removes_from_db(db_session, sample_user):
    delete_user(sample_user.id)
    assert get_user(sample_user.id) is None
```

## Async Tests
- Use `@pytest.mark.asyncio` for async test functions
- Use `async with get_session()` for database tests, not manual commit/rollback
- Mock external services, never call real APIs in tests

## Fixtures
- Prefer `tmp_path` over `tempfile` for temporary directories
- Database fixtures should use transactions that rollback after each test
- Shared fixtures go in `conftest.py`, not imported from other test files

## Assertions
- Use `assert x == y`, not `assertTrue(x == y)` or `assertEqual`
- For exceptions: `with pytest.raises(ValueError, match="expected message")`
- For approximate: `assert x == pytest.approx(y, rel=1e-3)`
- Never use bare `assert True` or `assert False`

## Mocking
- Mock at the boundary (where the code calls an external system)
- Use `unittest.mock.patch` or `monkeypatch` fixture
- Verify mock calls with `assert_called_once_with` or `call_args`
- Avoid mocking internal implementation details

## Coverage
- Every public function should have at least one test
- Test error paths and edge cases, not just happy path
- Parametrize tests for multiple input/output combinations
