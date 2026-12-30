FROM node:24-bookworm-slim
# Python reads the Python, Rust and .NET manifests.
RUN apt-get update && apt-get install -y --no-install-recommends git python3 && rm -rf /var/lib/apt/lists/* \
    && git config --system --add safe.directory '*'
WORKDIR /opt/project-ready
COPY package.json LICENSE ./
COPY bin bin
COPY vendor vendor
WORKDIR /work
ENTRYPOINT ["node", "/opt/project-ready/bin/ready.cjs"]
