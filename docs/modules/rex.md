# Module: `rex`

Rex persistent terminal multiplexer, login server with Tailscale Serve remote access, and CLI tooling.

[← Back to Modules Documentation](README.md) | [← Back to Main README](../../README.md)

- **Attribute**: `flake.nixosModules.rex`
- **Provided by**: feature [`rex`](../features/rex.md)

## Importing Hosts

- [`astrolabe`](../hosts/astrolabe.md): Headless VPS Server (adje.app public edge and core services).

- [`x240`](../hosts/x240.md): ThinkPad Laptop Workstation (Desktop graphical workstation).

## Declared Options

| Option Path | Type | Default | Example | Description |
| :--- | :--- | :--- | :--- | :--- |
| `rex.enable` | `boolean` | `true` | `true` | Whether to enable Rex terminal multiplexer and login server. |
| `rex.monitoring.dashboards` | `attribute set of (submodule)` | `{ }` | — | Grafana dashboards associated with this service. |
| `rex.monitoring.enable` | `boolean` | `true` | `true` | Whether to enable telemetry collection and health registration for this service. |
| `rex.monitoring.logFiles` | `attribute set of (submodule)` | `{ }` | — | File-based log sources associated with this service. |
| `rex.monitoring.metrics.address` | `string` | `"127.0.0.1"` | — | Bind address where this service exposes its Prometheus metrics endpoint. |
| `rex.monitoring.metrics.enable` | `boolean` | `false` | `true` | Whether to enable Prometheus metrics scraping for this service. |
| `rex.monitoring.metrics.path` | `string` | `"/metrics"` | — | HTTP path serving Prometheus metrics for this service. |
| `rex.monitoring.metrics.port` | `null or 16 bit unsigned integer; between 0 and 65535 (both inclusive)` | — | — | TCP port where this service exposes its Prometheus metrics endpoint. |
| `rex.monitoring.probe.enable` | `boolean` | `false` | `true` | Whether to enable blackbox health probing for this service. |
| `rex.monitoring.probe.module` | `one of "http_2xx", "tcp_connect", "icmp"` | `"http_2xx"` | — | Blackbox probe profile applied to this service endpoint. |
| `rex.monitoring.probe.target` | `null or string` | — | — | Target URL or `host:port` endpoint checked by the blackbox prober. |
| `rex.monitoring.rules` | `attribute set of (submodule)` | `{ }` | — | Alerting and recording rule groups associated with this service. |
| `rex.monitoring.units` | `list of string` | `[ ... ]` | — | Systemd units belonging to this service registered in `monitoring.watchedUnits` and journal tracking. |
| `rex.package` | `package` | `inputs.rex.packages.${pkgs.stdenv.hostPlatform.system}.rex` | — | Rex package providing the CLI, server, terminfo, and SSH guard. |
| `rex.principals` | `null or (list of string)` | — | — | Tailscale principal keys allowed to log into `rex.user` through the Rex login server. |
| `rex.resources.cpu.cores` | `null or string or list of signed integer` | — | — | Allowed CPU core mask (`AllowedCPUs`, e.g. `"0-1"` or `[0 1]`). |
| `rex.resources.cpu.quota` | `null or (Systemd `CPUQuota=` percentage string (e.g. `50%`, `150%`).)` | — | — | Hard CPU bandwidth ceiling (`CPUQuota`, e.g. `50%`, `200%`). |
| `rex.resources.cpu.weight` | `null or (Cgroups v2 relative scheduling weight integer strictly between `1` and `10000`.)` | — | — | Cgroups v2 relative CPU scheduling weight (`CPUWeight`, `1` to `10000`). |
| `rex.resources.deferOnBattery` | `boolean` | `false` | — | Whether to defer execution of this service's unit(s) while running on battery power. |
| `rex.resources.enable` | `boolean` | `true` | `true` | Whether to enable resource allocation for this service. |
| `rex.resources.io.readMax` | `null or (list of string)` | — | — | Per-device block read bandwidth limits (`IOReadBandwidthMax`, e.g. `["/dev/sda 20M"]`). |
| `rex.resources.io.weight` | `null or (Cgroups v2 relative scheduling weight integer strictly between `1` and `10000`.)` | — | — | Cgroups v2 relative block I/O scheduling weight (`IOWeight`, `1` to `10000`). |
| `rex.resources.io.writeMax` | `null or (list of string)` | — | — | Per-device block write bandwidth limits (`IOWriteBandwidthMax`, e.g. `["/dev/sda 20M"]`). |
| `rex.resources.memory.high` | `null or (Cgroup memory limit as an integer, size string (`B`/`K`/`M`/`G`/`T`/`P`), percentage (`%`), or `infinity`.)` | `"256M"` | — | Throttling and aggressive reclaim threshold (`MemoryHigh`). |
| `rex.resources.memory.low` | `null or (Cgroup memory limit as an integer, size string (`B`/`K`/`M`/`G`/`T`/`P`), percentage (`%`), or `infinity`.)` | — | — | Soft memory protection floor (`MemoryLow`). Protected under normal pressure. |
| `rex.resources.memory.max` | `null or (Cgroup memory limit as an integer, size string (`B`/`K`/`M`/`G`/`T`/`P`), percentage (`%`), or `infinity`.)` | `"512M"` | — | Hard memory ceiling (`MemoryMax`). Triggers OOM kill if exceeded. |
| `rex.resources.memory.min` | `null or (Cgroup memory limit as an integer, size string (`B`/`K`/`M`/`G`/`T`/`P`), percentage (`%`), or `infinity`.)` | — | — | Hard memory protection floor (`MemoryMin`). Never reclaimed by kernel. |
| `rex.resources.memory.swapMax` | `null or (Cgroup memory limit as an integer, size string (`B`/`K`/`M`/`G`/`T`/`P`), percentage (`%`), or `infinity`.)` | — | — | Hard swap usage ceiling (`MemorySwapMax`). |
| `rex.resources.oom.preference` | `null or Systemd `ManagedOOMPreference` policy (`none`, `avoid`, or `omit`).` | — | — | Hint passed to `systemd-oomd` (`ManagedOOMPreference`: `none`, `avoid`, or `omit`). |
| `rex.resources.oom.scoreAdjust` | `null or (Linux kernel `OOMScoreAdjust` integer strictly between `-1000` and `1000`.)` | — | — | Kernel OOM killer score bias (`OOMScoreAdjust`, `-1000` to `1000`). |
| `rex.resources.tasksMax` | `null or signed integer or string` | — | — | Maximum number of processes and threads permitted (`TasksMax`). |
| `rex.resources.tier` | `string` | `"standard"` | — | Workload resource tier (`resources.tiers.<name>`) assigned to this service's systemd unit(s). |
| `rex.resources.units` | `null or (list of string)` | — | — | Explicit systemd unit names managed for this service (`null` infers from `monitoring.units`). |
| `rex.socketActivation` | `boolean` | `false` | — | Whether systemd holds the login server sockets and starts `rex-login-server.service` on demand. |
| `rex.tailscaleServe.enable` | `boolean` | `true` | — | Expose the Rex login server over tailnet HTTPS via the host's Tailscale Serve. |
| `rex.tailscaleServe.httpsPort` | `16 bit unsigned integer; between 0 and 65535 (both inclusive)` | `7297` | — | Tailscale Serve HTTPS port for the Rex login server (Rex clients probe both 443 and 7297 automatically). |
| `rex.user` | `null or string` | — | — | Target operating system account mapped by the Rex login server. |
