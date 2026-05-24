# OpenClaw Homelab

Safe, repeatable setup notes and helper files for running OpenClaw in the JesterTek homelab.

This repository intentionally does **not** contain secrets, SSH private keys, gateway tokens, passwords, or device running-config exports.

## Current Deployment

- OpenClaw host: `mr-roboto` / `10.20.60.29`
- Public Control UI: `https://openclaw.jestertek.cc/`
- Docker repo on host: `/opt/openclaw`
- Config/state on host: `/srv/openclaw/config`
- Workspace on host: `/srv/openclaw/workspace`
- SSH key directory on host: `/srv/openclaw/ssh`
- Local derived image: `openclaw-with-ssh:latest`

## What This Repo Contains

- A derived Dockerfile that adds SSH tools to the official OpenClaw image.
- A Docker Compose override that mounts a host-managed SSH directory into OpenClaw.
- Rebuild and test scripts.
- A sanitized runbook for the web UI, SSH, and Aruba CX checks.

## What This Repo Must Not Contain

- `/srv/openclaw/ssh/openclaw_ed25519`
- OpenClaw gateway tokens
- `.env`
- `openclaw.json`
- Passwords
- Switch/router running configs
- Nginx Proxy Manager database files

## Quick Use

From the OpenClaw web UI, try:

```text
SSH to tberno@10.20.60.29 and run hostname, uptime, and nvidia-smi.
```

For Aruba CX:

```text
Use sshpass to SSH to admin@10.20.99.1 and run show running-config. Filter out lines containing password, ciphertext, radius-server, snmp-server community, or key before showing output. Summarize the config and do not print secrets.
```

Prefer storing device passwords in a password manager or secret store. The example above deliberately omits the password.

