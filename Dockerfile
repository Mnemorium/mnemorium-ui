# syntax=docker/dockerfile:1

# The web client is a static Flutter bundle served by nginx. The builder clones
# the pinned Flutter SDK and compiles the bundle inside the image, so
# `docker build .` works with nothing but Docker installed; the release workflow
# only supplies the version. Keep FLUTTER_VERSION in step with the other
# workflows.
FROM debian:bookworm-slim AS build

ARG FLUTTER_VERSION=3.50.1
ARG VERSION=0.0.0
ARG BUILD_NUMBER=1

ENV DEBIAN_FRONTEND=noninteractive
ENV FLUTTER_ROOT=/opt/flutter
ENV PATH="${FLUTTER_ROOT}/bin:${PATH}"

# The Flutter tool needs git and the archive tools; the web target needs no
# desktop libraries. Debian point releases move these packages, so pinning every
# version would make the image unbuildable as soon as the archive updates.
# hadolint ignore=DL3008
RUN apt-get update \
    && apt-get install --yes --no-install-recommends \
        ca-certificates \
        curl \
        git \
        unzip \
        xz-utils \
        zip \
    && rm -rf /var/lib/apt/lists/*

RUN git clone --depth 1 --branch "${FLUTTER_VERSION}" \
        https://github.com/flutter/flutter.git "${FLUTTER_ROOT}" \
    && flutter --disable-analytics \
    && flutter --version

WORKDIR /app

# Resolve the dependencies in their own layer so a source change does not re-run
# pub get.
COPY pubspec.yaml pubspec.lock ./
RUN flutter pub get

COPY . .

RUN flutter build web \
    --release \
    --no-web-resources-cdn \
    --web-content-hash \
    --base-href / \
    --build-name "${VERSION}" \
    --build-number "${BUILD_NUMBER}"

FROM nginxinc/nginx-unprivileged:1.29-alpine AS runtime

COPY docker/nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/build/web /usr/share/nginx/html
COPY LICENSE /usr/share/licenses/mnemorium-ui/LICENSE

EXPOSE 8080

# The unprivileged image listens on 8080 as uid 101; stating the user
# explicitly keeps the last USER non-root for the image scanners as well.
USER 101:101

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD ["wget", "-qO-", "http://127.0.0.1:8080/healthz"]

CMD ["nginx", "-g", "daemon off;"]
