import os
from pathlib import Path
import subprocess
import tempfile
import unittest


ROOT = Path(__file__).resolve().parents[1]


class RabbitMQSecurityImageTest(unittest.TestCase):
    def test_compose_uses_one_version_bound_broker_image(self):
        compose = (ROOT / "compose.yaml").read_text()
        qualified = (
            "${DUNE_RABBITMQ_SECURITY_IMAGE:-"
            "registry.funcom.com/funcom/self-hosting/seabass-server-rabbitmq:2196818-0-shipping}"
        )
        self.assertEqual(compose.count(qualified), 3)

    def test_builder_is_bound_to_exact_vendor_image_and_version(self):
        script = (ROOT / "scripts/build-rabbitmq-security-image.sh").read_text()
        self.assertIn(
            "sha256:395d2d85bb9bd42165421430959a832e2166c7518a31c48932450bbdf4f34f59",
            script,
        )
        self.assertIn("EXPECTED_RABBITMQ_VERSION:-3.13.7", script)
        self.assertIn("candidate does not preserve base layer", script)
        self.assertNotIn("docker pull", script)

    def test_layer_check_handles_docker_newlines_and_fails_closed(self):
        with tempfile.TemporaryDirectory() as directory:
            docker = Path(directory) / "docker"
            docker.write_text(
                """#!/usr/bin/env bash
case "$*" in
  'image inspect base --format {{.Id}}') echo sha256:base ;;
  'image inspect candidate --format {{.Id}}') echo sha256:candidate ;;
  'image inspect base --format '*) printf 'sha256:first\\nsha256:second\\n\\n' ;;
  'image inspect candidate --format '*)
    case "$LAYERS" in
      valid) printf 'sha256:first\\nsha256:second\\nsha256:added\\n\\n' ;;
      changed) printf 'sha256:first\\nsha256:wrong\\n\\n' ;;
      unavailable) exit 1 ;;
    esac ;;
  build*) ;;
  'run --rm --entrypoint rabbitmq-diagnostics candidate --version') echo 3.13.7 ;;
  *) exit 1 ;;
esac
"""
            )
            docker.chmod(0o755)
            for layers, expected_ok in (("valid", True), ("changed", False), ("unavailable", False)):
                with self.subTest(layers=layers):
                    result = subprocess.run(
                        ["bash", str(ROOT / "scripts/build-rabbitmq-security-image.sh")],
                        env=os.environ | {
                            "PATH": directory + os.pathsep + os.environ["PATH"],
                            "BASE_IMAGE": "base",
                            "EXPECTED_BASE_IMAGE_ID": "sha256:base",
                            "CANDIDATE_IMAGE": "candidate",
                            "EXPECTED_RABBITMQ_VERSION": "3.13.7",
                            "LAYERS": layers,
                        },
                        capture_output=True,
                        text=True,
                        timeout=10,
                    )
                    self.assertEqual(result.returncode == 0, expected_ok, result.stderr)
                    if layers == "changed":
                        self.assertIn("candidate does not preserve base layer 1", result.stderr)


if __name__ == "__main__":
    unittest.main()
