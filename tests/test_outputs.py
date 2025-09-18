import subprocess
from pathlib import Path


def test_unique_ip_count():
    script = Path(__file__).parent.parent / "solution.sh"
    test_log = Path(__file__).parent.parent / "test-log.txt"

    result = subprocess.run(
        ["/bin/bash", str(script), str(test_log)],
        capture_output=True,
        text=True
    )
    output = result.stdout.strip()

    assert output == "4", f"Expected 4 but got {output}"
