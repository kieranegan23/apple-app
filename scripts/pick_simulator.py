"""Print the UDID of an available iPhone simulator on the newest installed iOS runtime."""
import json
import subprocess

IOS_RUNTIME_MARKER = ".SimRuntime.iOS-"


def _runtime_version(runtime_id: str) -> tuple[int, ...]:
    version = runtime_id.rsplit(IOS_RUNTIME_MARKER, 1)[-1]
    return tuple(int(part) for part in version.split("-") if part.isdigit())


def pick_iphone_udid() -> str:
    output = subprocess.run(
        ["xcrun", "simctl", "list", "devices", "available", "-j"],
        capture_output=True,
        text=True,
        check=True,
    ).stdout
    devices_by_runtime: dict[str, list[dict]] = json.loads(output)["devices"]
    ios_runtimes = sorted(
        (runtime for runtime in devices_by_runtime if IOS_RUNTIME_MARKER in runtime),
        key=_runtime_version,
        reverse=True,
    )
    for runtime in ios_runtimes:
        for device in devices_by_runtime[runtime]:
            if device["name"].startswith("iPhone"):
                return device["udid"]
    raise SystemExit("No available iPhone simulator found")


def main() -> None:
    print(pick_iphone_udid())


if __name__ == "__main__":
    main()
