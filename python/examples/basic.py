"""Example: credentials come from HITECHCLOUD_TOKEN."""

from hitechcloud_storage import ApiError, Storage


def main() -> None:
    client = Storage()
    try:
        print(client.services.service())
    except ApiError as exc:
        print(f"HTTP {exc.status} {exc.code or ''}: {exc.message}")


if __name__ == "__main__":
    main()
