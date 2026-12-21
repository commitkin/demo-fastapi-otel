# FastAPI exception logging replay

[Commitkin](https://www.commitkin.com) runs FastAPI’s existing exception logging test against the [OpenTelemetry API demo](https://github.com/commitkin/demo-opentelemetry-api). This is an independent historical reproduction, unaffiliated with either project.

The MIT-licensed FastAPI package, test module, fixture and package initializers come unchanged from [0ff563d32852](https://github.com/fastapi/fastapi/tree/0ff563d328525a8e963d2ecc50e0e63ad737af06), the parent of #16881. The reduced manifest keeps the original direct requirements and pytest configuration, including warnings as errors. The hashed requirements select Linux x86-64 CPython 3.14 wheels from that revision’s uv.lock. Run from the source tree.

The runner replaces the registry API pin 1.45.2 with each built development wheel. The release SDK pins the release API exactly. Instead, demo/setup.sh builds the matching SDK and semantic conventions offline from the same [parent](https://github.com/open-telemetry/opentelemetry-python/tree/9ec2d312462e12ae5677a6a4dc1c03b0deb32af5) on both sides. Each subdirectory includes the original Apache-2.0 license, source, build manifest and readme. No upstream workflows are included.

    python -m pytest tests/test_telemetry/test_exceptions.py::test_exception_is_logged_once_with_trace_context

Both parameter values install a logger provider explicitly. The endpoint intentionally raises an exception. The test expects HTTP 500 and one log record with trace context. It does not test the default provider path or either published 1.46 release.
