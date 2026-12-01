FROM debian:trixie-slim

RUN apt-get update && \
    apt-get install -y \
    gcc-arm-none-eabi \
    build-essential \
    git \
    cmake \
    libgmp-dev libmpfr-dev libmpc-dev \
    zip \
    protobuf-c-compiler \
    python3 \
    python3-dev \
    python3-pyelftools \
    python3-usb \
    python3-pip \
    && rm -rf /var/lib/apt/lists/*

# Unfortunately, "--break-system-packages" is required to install a package
# system-wide. The recommended way to avoid this is to create and activate a
# venv but that seems redundant for a container where we're managing the
# environment. 
RUN pip install --break-system-packages --no-cache-dir \
    cryptography \
    pyhy \
    ar
