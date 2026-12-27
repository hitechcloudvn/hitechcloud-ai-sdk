"""Example: credentials come from HITECHCLOUD_AI_KEY."""

from hitechcloud_ai import Ai, ApiError


def main() -> None:
    client = Ai()
    try:
        print(client.models.list_models())
    except ApiError as exc:
        print(f"HTTP {exc.status} {exc.code or ''}: {exc.message}")


if __name__ == "__main__":
    main()
