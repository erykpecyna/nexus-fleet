# First fleet node — standalone seed (no `seed` key in node.json).
{ ... }:
{
  networking.hostName = "nexus-node-1";

  services.nexus-node = {
    nodeId = "node-1";
    # Docker-only fleet: run the prebuilt image published by the
    # nexus release pipeline. CHANNEL REF (2.4c): :stable moves only
    # via the nexus repo's manual promote workflow — this file no
    # longer changes per release. The ledger of "what runs where" =
    # GH releases + promote run history + VL nexus_peer_version
    # notes. :canary (node-2) moves automatically at the end of every
    # release; :latest stays banned (eval gate allowlist). Rollback
    # = promote an older version, press update stack; break-glass =
    # hand-edit to an explicit :X.Y.Z (or @sha256) pin. History:
    # version-pinned through 0.4.0 (2026-10-22, the honest-severities
    # reform — node-1's 0.2.1→0.4.0 jump proved window transitivity:
    # protocol v1 throughout, additive-only wire, every adjacent pair
    # gate-proved in CI; the 2.4 rehearsal update→rollback→roll-forward
    # proved NodeId stability end-to-end; digest pinning stays
    # optional hardening for the break-glass pin).
    containerImage = "ghcr.io/erykpecyna/nexus-node:stable";
    # Module contract: null → key omitted from node.json.
    # TODO(operator): real geographic location of the VM host.
    latitude = null;
    longitude = null;
    # Bridge-only deployment: no br0 LAN IP and no user-defined
    # telemetry network — REST/metrics are published on distinct host
    # ports (node-1 takes the canonical 18080/19464 pair).
    restPort = 18080;
    metricsPort = 19464;
    # Log shipping to VictoriaLogs (OTLP ingest) on the docker host.
    # The built-in bridge's gateway (172.17.0.1) is the host itself,
    # so no docker-DNS name or nexus-net attachment is needed.
    logsUrl = "http://172.17.0.1:9428/insert/opentelemetry/v1/logs";
    # Metrics push (VictoriaMetrics OTLP ingest) — same bridge-gateway
    # rationale; the node appears in Grafana on its first push.
    metricsOtlpUrl = "http://172.17.0.1:8428/opentelemetry/v1/metrics";
    # Mgmt tunnel (docs/MGMT_TUNNEL.md in the private repo): operator
    # SSH over the iroh overlay — zero inbound ports (the tunnel rides
    # the node's own iroh endpoint; the firewall above is unchanged).
    # Token + operator authorized_keys are HOST-LOCAL data on the
    # Unraid appdata share, bind-mounted read-only into the container
    # at the canonical paths — never in the image, never in node.json
    # (which is 0644). The paths mirror the actual .213 deployment.
    mgmt = {
      enable = true;
      tokenFile = "/mnt/user/appdata/nexus-node-1/mgmt.token";
      operatorKeysFile = "/mnt/user/appdata/nexus-node-1/authorized_keys";
      targetPort = 22;
    };
  };

  # Remaining identity is DATA (module design): provisioning may
  # write /etc/nexus/node.json out-of-band; anything set there wins
  # over module-prepopulated keys.
}