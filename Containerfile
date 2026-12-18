# bookmark_handoff's zipapp, with the libraries requirements.txt pins by hash vendored in:
#   uv pip compile --generate-hashes --universal requirements.in -o requirements.txt
FROM docker.io/library/python:3.15-alpine@sha256:13776e2caf0d34b5e76aedb7cec8682d4912b694e2cfda15ec7391124c1d211b AS build
COPY build.py requirements.txt /build/
COPY src /build/src
RUN python3 /build/build.py /bookmark_handoff

FROM docker.io/library/python:3.15-alpine@sha256:13776e2caf0d34b5e76aedb7cec8682d4912b694e2cfda15ec7391124c1d211b
# Nothing installs at run time, and pip's vendored urllib3 and msgpack would fail the scan
# gate.
RUN python3 -m pip uninstall -y pip
COPY --from=build /bookmark_handoff /usr/local/bin/bookmark_handoff
ENTRYPOINT ["python3", "/usr/local/bin/bookmark_handoff"]
