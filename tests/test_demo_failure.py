"""Deliberately failing test, used to demonstrate that the pipeline blocks a broken change."""


def test_deliberate_failure():
    assert 1 + 1 == 3, "Demo: this test fails on purpose to show the red pipeline"
