alias pc="podman-compose"

# Point Docker clients at the Podman machine when it's running. Checking for
# its API socket rather than running `podman machine inspect` keeps ~40 ms off
# every shell start. The path is the default machine's, as given by
# `podman machine inspect --format '{{.ConnectionInfo.PodmanSocket.Path}}'`.
__podman_socket="${TMPDIR%/}/podman/podman-machine-default-api.sock"
if [ -n "${TMPDIR:-}" ] && [ -S "${__podman_socket}" ]; then
  export DOCKER_HOST="unix://${__podman_socket}"
  export TESTCONTAINERS_RYUK_DISABLED=true
fi
unset __podman_socket
