FROM ubuntu:24.04

LABEL org.opencontainers.image.authors="You Qi <choongyouqi@hotmail.com>"

# https://developer.android.com/studio#command-tools
ARG VERSION_TOOLS="16111833"

ENV ANDROID_SDK_ROOT="/sdk" \
    ANDROID_HOME="/sdk" \
    JAVA_HOME="/usr/lib/jvm/java-21-openjdk-amd64" \
    DEBIAN_FRONTEND="noninteractive" \
    LANG="en_US.UTF-8" \
    LANGUAGE="en_US:en" \
    LC_ALL="en_US.UTF-8"

ENV PATH="${JAVA_HOME}/bin:${ANDROID_SDK_ROOT}/cmdline-tools/latest/bin:${ANDROID_SDK_ROOT}/platform-tools:${PATH}"

RUN apt-get -qq update \
    && apt-get install -qqy --no-install-recommends \
        bzip2 \
        ca-certificates \
        curl \
        git \
        html2text \
        jq \
        libc6-i386 \
        lib32gcc-s1 \
        lib32ncurses6 \
        lib32stdc++6 \
        lib32z1 \
        locales \
        openjdk-21-jdk \
        unzip \
    && locale-gen en_US.UTF-8 \
    && rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*

RUN curl -fsSL "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o /tmp/awscliv2.zip \
    && unzip -q /tmp/awscliv2.zip -d /tmp \
    && /tmp/aws/install \
    && rm -rf /tmp/awscliv2.zip /tmp/aws \
    && aws --version

RUN curl -fsSL "https://dl.google.com/android/repository/commandlinetools-linux-${VERSION_TOOLS}_latest.zip" -o /tmp/tools.zip \
    && unzip -q /tmp/tools.zip -d /tmp \
    && mkdir -p "${ANDROID_SDK_ROOT}/cmdline-tools" \
    && mv /tmp/cmdline-tools "${ANDROID_SDK_ROOT}/cmdline-tools/latest" \
    && rm -rf /tmp/cmdline-tools /tmp/tools.zip

COPY packages.txt /sdk/packages.txt

RUN mkdir -p /root/.android "${ANDROID_SDK_ROOT}/licenses" \
    && touch /root/.android/repositories.cfg \
    && yes | sdkmanager --sdk_root="${ANDROID_SDK_ROOT}" --licenses >/dev/null \
    && tr -d '\r' < /sdk/packages.txt > /tmp/packages.txt \
    && sdkmanager --sdk_root="${ANDROID_SDK_ROOT}" --update \
    && sdkmanager --sdk_root="${ANDROID_SDK_ROOT}" --package_file=/tmp/packages.txt \
    && rm -f /tmp/packages.txt
