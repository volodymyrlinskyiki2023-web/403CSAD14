from add import add
from hello import get_message


def test_basic_addition():
    assert add(2, 3) == 5


def test_hello_message():
    assert get_message() == "Hello, World!"
