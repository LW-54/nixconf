# Module: `tailscale`

Tailscale WireGuard mesh VPN daemon, firewall rules, and persistent node identity.

[← Back to Modules Documentation](README.md) | [← Back to Main README](../../README.md)

- **Attribute**: `flake.nixosModules.tailscale`
- **Provided by**: feature [`tailscale`](../features/tailscale.md)

## Importing Hosts

- [`astrolabe`](../hosts/astrolabe.md): Headless VPS Server (adje.app public edge and core services).

- [`x240`](../hosts/x240.md): ThinkPad Laptop Workstation (Desktop graphical workstation).

## Declared Options

| Option Path | Type | Default | Example | Description |
| :--- | :--- | :--- | :--- | :--- |
| `tailscale.enable` | `boolean` | `true` | `true` | Whether to enable Tailscale mesh VPN daemon. |
| `tailscale.extraSetFlags` | `list of string` | `[ ]` | — | Additional flags passed to `tailscale set` via `services.tailscale.extraSetFlags`. |
| `tailscale.monitoring.dashboards` | `attribute set of (submodule)` | `{ }` | — | Grafana dashboards associated with this service. |
| `tailscale.monitoring.enable` | `boolean` | `true` | `true` | Whether to enable telemetry collection and health registration for this service. |
| `tailscale.monitoring.logFiles` | `attribute set of (submodule)` | `{ }` | — | File-based log sources associated with this service. |
| `tailscale.monitoring.metrics.address` | `string` | `"127.0.0.1"` | — | Bind address where this service exposes its Prometheus metrics endpoint. |
| `tailscale.monitoring.metrics.enable` | `boolean` | `false` | `true` | Whether to enable Prometheus metrics scraping for this service. |
| `tailscale.monitoring.metrics.path` | `string` | `"/metrics"` | — | HTTP path serving Prometheus metrics for this service. |
| `tailscale.monitoring.metrics.port` | `null or 16 bit unsigned integer; between 0 and 65535 (both inclusive)` | — | — | TCP port where this service exposes its Prometheus metrics endpoint. |
| `tailscale.monitoring.probe.enable` | `boolean` | `false` | `true` | Whether to enable blackbox health probing for this service. |
| `tailscale.monitoring.probe.module` | `one of "http_2xx", "tcp_connect", "icmp"` | `"http_2xx"` | — | Blackbox probe profile applied to this service endpoint. |
| `tailscale.monitoring.probe.target` | `null or string` | — | — | Target URL or `host:port` endpoint checked by the blackbox prober. |
| `tailscale.monitoring.rules` | `attribute set of (submodule)` | `{ }` | — | Alerting and recording rule groups associated with this service. |
| `tailscale.monitoring.units` | `list of string` | `[ ... ]` | — | Systemd units belonging to this service registered in `monitoring.watchedUnits` and journal tracking. |
| `tailscale.openFirewall` | `boolean` | `true` | — | Whether to open the Tailscale WireGuard UDP port in the host firewall. |
| `tailscale.resources.cpu.cores` | `null or string or list of signed integer` | — | — | Allowed CPU core mask (`AllowedCPUs`, e.g. `"0-1"` or `[0 1]`). |
| `tailscale.resources.cpu.quota` | `null or (Systemd `CPUQuota=` percentage string (e.g. `50%`, `150%`).)` | — | — | Hard CPU bandwidth ceiling (`CPUQuota`, e.g. `50%`, `200%`). |
| `tailscale.resources.cpu.weight` | `null or (Cgroups v2 relative scheduling weight integer strictly between `1` and `10000`.)` | — | — | Cgroups v2 relative CPU scheduling weight (`CPUWeight`, `1` to `10000`). |
| `tailscale.resources.deferOnBattery` | `boolean` | `false` | — | Whether to defer execution of this service's unit(s) while running on battery power. |
| `tailscale.resources.enable` | `boolean` | `true` | `true` | Whether to enable resource allocation for this service. |
| `tailscale.resources.io.readMax` | `null or (list of string)` | — | — | Per-device block read bandwidth limits (`IOReadBandwidthMax`, e.g. `["/dev/sda 20M"]`). |
| `tailscale.resources.io.weight` | `null or (Cgroups v2 relative scheduling weight integer strictly between `1` and `10000`.)` | — | — | Cgroups v2 relative block I/O scheduling weight (`IOWeight`, `1` to `10000`). |
| `tailscale.resources.io.writeMax` | `null or (list of string)` | — | — | Per-device block write bandwidth limits (`IOWriteBandwidthMax`, e.g. `["/dev/sda 20M"]`). |
| `tailscale.resources.memory.high` | `null or (Cgroup memory limit as an integer, size string (`B`/`K`/`M`/`G`/`T`/`P`), percentage (`%`), or `infinity`.)` | `"256M"` | — | Throttling and aggressive reclaim threshold (`MemoryHigh`). |
| `tailscale.resources.memory.low` | `null or (Cgroup memory limit as an integer, size string (`B`/`K`/`M`/`G`/`T`/`P`), percentage (`%`), or `infinity`.)` | `"32M"` | — | Soft memory protection floor (`MemoryLow`). Protected under normal pressure. |
| `tailscale.resources.memory.max` | `null or (Cgroup memory limit as an integer, size string (`B`/`K`/`M`/`G`/`T`/`P`), percentage (`%`), or `infinity`.)` | `"512M"` | — | Hard memory ceiling (`MemoryMax`). Triggers OOM kill if exceeded. |
| `tailscale.resources.memory.min` | `null or (Cgroup memory limit as an integer, size string (`B`/`K`/`M`/`G`/`T`/`P`), percentage (`%`), or `infinity`.)` | `"16M"` | — | Hard memory protection floor (`MemoryMin`). Never reclaimed by kernel. |
| `tailscale.resources.memory.swapMax` | `null or (Cgroup memory limit as an integer, size string (`B`/`K`/`M`/`G`/`T`/`P`), percentage (`%`), or `infinity`.)` | — | — | Hard swap usage ceiling (`MemorySwapMax`). |
| `tailscale.resources.oom.preference` | `null or Systemd `ManagedOOMPreference` policy (`none`, `avoid`, or `omit`).` | — | — | Hint passed to `systemd-oomd` (`ManagedOOMPreference`: `none`, `avoid`, or `omit`). |
| `tailscale.resources.oom.scoreAdjust` | `null or (Linux kernel `OOMScoreAdjust` integer strictly between `-1000` and `1000`.)` | — | — | Kernel OOM killer score bias (`OOMScoreAdjust`, `-1000` to `1000`). |
| `tailscale.resources.tasksMax` | `null or signed integer or string` | — | — | Maximum number of processes and threads permitted (`TasksMax`). |
| `tailscale.resources.tier` | `string` | `"critical"` | — | Workload resource tier (`resources.tiers.<name>`) assigned to this service's systemd unit(s). |
| `tailscale.resources.units` | `null or (list of string)` | — | — | Explicit systemd unit names managed for this service (`null` infers from `monitoring.units`). |
| `tailscale.trustInterface` | `boolean` | `true` | — | Whether to trust the Tailscale network interface in the host firewall so tailnet clients can reach local services (e.g. SSH). |
| `tailscale.useRoutingFeatures` | `one of "none", "client", "server", "both"` | `"client"` | — | Tailscale routing features to enable (sets reverse-path filtering and IP forwarding accordingly). |
