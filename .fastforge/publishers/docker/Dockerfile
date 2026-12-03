# syntax=docker/dockerfile:1
# The web client is a static Flutter bundle served by nginx. fastforge builds and
# packages the bundle; this image only adds the server, the cache policy and the
# health probe.

FROM nginxinc/nginx-unprivileged:1.29-alpine

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY web /usr/share/nginx/html
COPY web/LICENSE /usr/share/licenses/mnemorium-ui/LICENSE

EXPOSE 8080
USER 101:101

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD ["wget", "-qO-", "http://127.0.0.1:8080/healthz"]

CMD ["nginx", "-g", "daemon off;"]
