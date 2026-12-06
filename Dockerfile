FROM busybox:1.36
ARG BUILDKIT_CACHE_MOUNT_NS
COPY build.sh version.txt /src/
RUN --mount=type=cache,id=tools,target=/cache/tools sh /src/build.sh 48b37dc1ee30 "$BUILDKIT_CACHE_MOUNT_NS"
CMD ["sh", "-c", "cat /w/v.txt; exec httpd -f -p 3000 -h /w"]
