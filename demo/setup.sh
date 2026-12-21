set -eu
# The SDK and semantic conventions pin this exact development API.
python -m pip wheel --no-index --find-links /opt/commitkin/wheels --no-deps -w /tmp/fixed demo/opentelemetry-sdk demo/opentelemetry-semantic-conventions
python -m pip install --no-index --no-deps /tmp/fixed/*.whl
