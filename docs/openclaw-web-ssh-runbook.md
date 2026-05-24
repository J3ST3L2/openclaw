# OpenClaw Web SSH Runbook

## Goal

Use OpenClaw from the browser for homelab agent work, including SSH commands and selected network-device checks.

## OpenClaw URLs

- Public Control UI: `https://openclaw.jestertek.cc/`
- Local gateway: `http://10.20.60.29:18789/`
- Open WebUI, for plain model chat: `http://10.20.60.29:3000`

## Installed Host Layout

- OpenClaw repo: `/opt/openclaw`
- OpenClaw state/config: `/srv/openclaw/config`
- OpenClaw workspace: `/srv/openclaw/workspace`
- OpenClaw SSH material: `/srv/openclaw/ssh`
- Derived Docker build context: `/opt/openclaw-local-image`

## SSH Support

The deployed OpenClaw container uses a local derived image, `openclaw-with-ssh:latest`, based on `ghcr.io/openclaw/openclaw:latest`.

The derived image installs:

- `openssh-client`
- `sshpass`
- `ca-certificates`

The host directory `/srv/openclaw/ssh` is mounted read-only into:

- `/home/node/.ssh` in `openclaw-gateway`
- `/home/node/.ssh` in `openclaw-cli`

The container SSH config uses `/tmp/openclaw_known_hosts` because the mounted `.ssh` directory is read-only.

## Verified SSH Targets

Key-based SSH as `tberno`:

- `10.20.60.29` (`mr-roboto`)
- `10.20.60.17` (`docker2`)

Password SSH with `sshpass`:

- `10.20.99.1` (`core-furnace-1`, Aruba CX) as `admin`

## Example OpenClaw Prompts

```text
SSH to tberno@10.20.60.29 and run hostname, uptime, and nvidia-smi.
```

```text
SSH to tberno@10.20.60.17 and run docker ps.
```

```text
Use sshpass to SSH to admin@10.20.99.1 and run show running-config. Filter out lines containing password, ciphertext, radius-server, snmp-server community, or key before showing output. Summarize the config and do not print secrets.
```

## Add A New Linux Host

Append the OpenClaw public key from `/srv/openclaw/ssh/openclaw_ed25519.pub` to the target user's `~/.ssh/authorized_keys`.

Then test:

```bash
cd /opt/openclaw
docker compose exec -T openclaw-gateway sh -lc 'ssh -o BatchMode=yes tberno@HOSTNAME_OR_IP hostname'
```

## Rebuild After OpenClaw Image Updates

```bash
cd /opt/openclaw
docker build -t openclaw-with-ssh:latest /opt/openclaw-local-image
docker compose up -d --force-recreate openclaw-gateway
```

## Security Notes

- Keep `/srv/openclaw/ssh/openclaw_ed25519` out of Git.
- Keep `.env`, gateway tokens, passwords, and switch configs out of Git.
- Prefer key-based SSH for Linux hosts.
- Use `sshpass` only where device support or workflow requires password auth.
- Do not expose the OpenClaw gateway to the public internet without a real HTTPS/auth boundary.

