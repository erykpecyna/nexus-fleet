# nexus-fleet — archived

**This repository was deprecated and archived on 2026-11-28. It is no
longer maintained and must not be used for new deployments.**

The standalone Nexus node and its Unraid stable/canary deployment are
owned by the private [`nexus`](https://github.com/erykpecyna/nexus)
repository:

- `docker-compose.yml` and `docker-compose.br0.yml` are the canonical
  Compose templates;
- `docs/FLEET_DOCKER_RUNBOOK.md` documents the node-1 stable anchor and
  node-2 canary, their environment settings, rollout, and rollback;
- `scripts/seed-from-ticket.sh` is the maintained seed-extraction
  helper;
- the `compose` GitHub Actions workflow validates the deployment
  templates.

The composed Neats product platform is owned by the private
`neats-fleet` repository, which is the only active fleet inventory and
platform-release repository.

This repository's NixOS mirror module, `qcow2` outputs, node inventory,
and eval workflow belong to the parked standalone-VM deployment path.
They remain in Git history for reference only. Archiving this repository
does not affect running containers: they consume GHCR images and
host-local Compose/configuration, not this repository at runtime.
