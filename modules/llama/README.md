# Kokoro-82M text-to-speech

`kokoro.nix` runs the upstream [Kokoro-FastAPI](https://github.com/remsky/Kokoro-FastAPI)
CPU container using NixOS OCI containers (Podman by default). No GPU or extra
flake input is needed. Models and voices are baked into the image; do not mount
an empty directory over them. The image is downloaded on first start, which
requires network access and may take a while.

Add this to a host configuration (adjust the import path), or add the module to
that host's `modules` list in `flake.nix`:

```nix
{
  imports = [ ../../modules/llama/kokoro.nix ];
}
```

Importing the module starts Kokoro automatically after a rebuild, for example:
`sudo nixos-rebuild switch --flake .#raikou`. To stop or start it temporarily,
use `sudo systemctl stop podman-kokoro` or `sudo systemctl start podman-kokoro`.

- Web UI: <http://127.0.0.1:8880/web>
- API docs: <http://127.0.0.1:8880/docs>
- OpenAI-compatible base URL: `http://127.0.0.1:8880/v1` (dummy API key if required)
- Logs: `journalctl -u podman-kokoro -f` (or `docker-kokoro` with the Docker backend)

Generate a WAV file:

```sh
curl --fail-with-body http://127.0.0.1:8880/v1/audio/speech \
  -H 'Content-Type: application/json' \
  -d '{"model":"kokoro","input":"Hello from NixOS!","voice":"af_bella","response_format":"wav"}' \
  --output speech.wav
```

## Access from other machines

The default binds only to localhost and does not open the firewall. For a trusted
LAN, explicitly opt in:

```nix
services.kokoro = {
  listenAddress = "0.0.0.0";
  port = 8880;
  openFirewall = true;
};
```

**The API has no authentication.** Do not expose it to the public internet;
prefer a VPN or an authenticated reverse proxy. Opening the firewall permits
access on all interfaces, so use interface-specific firewall rules instead if
access must be limited to a particular network.

The default CPU image is release-tagged. For immutable deployments, override
`services.kokoro.image` with a verified `ghcr.io/...@sha256:...` image reference.
Additional upstream settings can be supplied via `services.kokoro.environment`;
`HOST`, `PORT`, and `USE_GPU` are reserved by this CPU module.
