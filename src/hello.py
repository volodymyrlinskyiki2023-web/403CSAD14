"""Кросплатформний застосунок Hello World."""


def get_message() -> str:
    return "Hello, World!"


def main() -> int:
    print(get_message())
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
