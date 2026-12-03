# Android CI Image

Docker image for Android CI builds, based on `ubuntu:24.04` and published to GitHub Container Registry (`ghcr.io/choongyouqi/android-ci-image`).

## Included Tools

- **Base OS**: Ubuntu 24.04 (`en_US.UTF-8` locale)
- **JDK**: OpenJDK 21 (`JAVA_HOME=/usr/lib/jvm/java-21-openjdk-amd64`)
- **Android SDK** (`ANDROID_SDK_ROOT=/sdk`, `ANDROID_HOME=/sdk`):
  - Command-line tools (`VERSION_TOOLS=16111833`)
  - `platform-tools`
  - `platforms;android-36`
  - `build-tools;37.0.0`
- **CLI & Utilities**: AWS CLI v2, `git`, `curl`, `jq`, `html2text`, `bzip2`, `unzip`, and 32-bit compatibility libraries

## Usage

Pull the image from GitHub Container Registry:

```bash
docker pull ghcr.io/choongyouqi/android-ci-image:latest
```

Build locally:

```bash
docker build -t android-ci-image .
```

## Publishing

Pushes to `main` automatically build and publish the image via GitHub Actions (`.github/workflows/docker.yml`) to `ghcr.io/choongyouqi/android-ci-image`.
