# Modules

Every NixOS module exported on `flake.nixosModules`.

[← Back to Main README](../../README.md)

| Module | Provided by | Description | Docs |
| :--- | :--- | :--- | :--- |
| [`agy`](agy.md) | feature [`antigravity`](../features/antigravity.md) | NixOS module exported by feature 'antigravity'. | [More →](agy.md) |
| [`agy-config`](agy-config.md) | feature [`antigravity`](../features/antigravity.md) | NixOS module exported by feature 'antigravity'. | [More →](agy-config.md) |
| [`agy-hub`](agy-hub.md) | feature [`antigravity`](../features/antigravity.md) | NixOS module exported by feature 'antigravity'. | [More →](agy-hub.md) |
| [`agy-remote-control`](agy-remote-control.md) | feature [`antigravity`](../features/antigravity.md) | NixOS module exported by feature 'antigravity'. | [More →](agy-remote-control.md) |
| [`alloy`](alloy.md) | implementation [`alloy`](../implementations/alloy.md) | Telemetry collection agent implementation using Grafana Alloy for metrics scraping, log shipping, and blackbox probing. | [More →](alloy.md) |
| [`astrolabe`](astrolabe.md) | host [`astrolabe`](../hosts/astrolabe.md) | Headless VPS Server (adje.app public edge and core services). | [More →](astrolabe.md) |
| [`astrolabe-disk`](astrolabe-disk.md) | host [`astrolabe`](../hosts/astrolabe.md) | NixOS module exported by host 'astrolabe'. | [More →](astrolabe-disk.md) |
| [`astrolabe-hardware`](astrolabe-hardware.md) | host [`astrolabe`](../hosts/astrolabe.md) | NixOS module exported by host 'astrolabe'. | [More →](astrolabe-hardware.md) |
| [`astrolabe-resources`](astrolabe-resources.md) | host [`astrolabe`](../hosts/astrolabe.md) | NixOS module exported by host 'astrolabe'. | [More →](astrolabe-resources.md) |
| [`astrolabe-services`](astrolabe-services.md) | host [`astrolabe`](../hosts/astrolabe.md) | NixOS module exported by host 'astrolabe'. | [More →](astrolabe-services.md) |
| [`astrolabe-system`](astrolabe-system.md) | host [`astrolabe`](../hosts/astrolabe.md) | NixOS module exported by host 'astrolabe'. | [More →](astrolabe-system.md) |
| [`attic`](attic.md) | feature [`attic`](../features/attic.md) | Self-hosted Attic Nix binary cache server with content-defined chunking deduplication, local storage, and automatic LRU garbage collection. | [More →](attic.md) |
| [`audio`](audio.md) | feature [`audio`](../features/audio.md) | PipeWire sound server and real-time audio processing stack. | [More →](audio.md) |
| [`auth`](auth.md) | contract [`auth`](../contracts/auth.md) | Declarative single sign-on (SSO), forward authentication, access control policy, and LDAP directory contract. | [More →](auth.md) |
| [`authelia`](authelia.md) | implementation [`authelia`](../implementations/authelia.md) | Centralized SSO, forward authentication, 2FA, and LDAP directory implementation using Authelia and LLDAP. | [More →](authelia.md) |
| [`backup`](backup.md) | contract [`backup`](../contracts/backup.md) | Declarative multi-provider backup contract separating per-provider schedules/retention, host vs shared repository scopes, per-service units, and boot-time most-recent auto-restore. | [More →](backup.md) |
| [`bitwarden-desktop`](bitwarden-desktop.md) | feature [`bitwarden`](../features/bitwarden.md) | NixOS module exported by feature 'bitwarden'. | [More →](bitwarden-desktop.md) |
| [`bw`](bw.md) | feature [`bitwarden`](../features/bitwarden.md) | NixOS module exported by feature 'bitwarden'. | [More →](bw.md) |
| [`caddy`](caddy.md) | implementation [`caddy`](../implementations/caddy.md) | Automated TLS virtual host reverse proxy implementation using Caddy. | [More →](caddy.md) |
| [`cgroups`](cgroups.md) | implementation [`cgroups`](../implementations/cgroups.md) | Systemd control groups v2 tiering, OOM ordering, power policy, local disk volumes, and remote storage budget implementation. | [More →](cgroups.md) |
| [`contracts`](contracts.md) | — | Exported NixOS module 'contracts'. | [More →](contracts.md) |
| [`copyparty`](copyparty.md) | feature [`copyparty`](../features/copyparty.md) | Self-hosted multi-protocol file server, resumable upload hub, and cloud storage browser via Copyparty. | [More →](copyparty.md) |
| [`cosmic`](cosmic.md) | feature [`cosmic`](../features/cosmic.md) | Next-generation COSMIC desktop environment and greeter. | [More →](cosmic.md) |
| [`cursor`](cursor.md) | feature [`cursor`](../features/cursor.md) | XCursor theme configuration and icon assets. | [More →](cursor.md) |
| [`default-user`](default-user.md) | contract [`default-user`](../contracts/default-user.md) | Default primary user account identification, credentials, and configuration injection. | [More →](default-user.md) |
| [`direnv`](direnv.md) | feature [`direnv`](../features/direnv.md) | Per-directory declarative shell environment integration via nix-direnv. | [More →](direnv.md) |
| [`disko`](disko.md) | feature [`disko`](../features/disko.md) | Declarative disk partitioning and filesystem layouts via Disko. | [More →](disko.md) |
| [`docker`](docker.md) | feature [`docker`](../features/docker.md) | Docker application container engine, socket activation, and state persistence. | [More →](docker.md) |
| [`dolphin`](dolphin.md) | feature [`dolphin`](../features/dolphin.md) | KDE Dolphin file manager with Wayland integration and isolated runtime plugins. | [More →](dolphin.md) |
| [`fonts`](fonts.md) | feature [`fonts`](../features/fonts.md) | System typography and developer monospace font packages. | [More →](fonts.md) |
| [`foot`](foot.md) | feature [`foot`](../features/foot.md) | Fast, lightweight Wayland terminal emulator with server-client architecture. | [More →](foot.md) |
| [`git`](git.md) | feature [`git`](../features/git.md) | Git version control system, global/per-user configuration, and Bitwarden GitHub SSH/CLI shells. | [More →](git.md) |
| [`grafana`](grafana.md) | implementation [`grafana`](../implementations/grafana.md) | Full observability stack implementation using Grafana, VictoriaMetrics, VictoriaLogs, vmalert, Alertmanager, and Grafana Alloy. | [More →](grafana.md) |
| [`greetd`](greetd.md) | feature [`greetd`](../features/greetd.md) | Lightweight console greeter and graphical session launcher via tuigreet. | [More →](greetd.md) |
| [`helium`](helium.md) | feature [`helium`](../features/helium.md) | Helium web browser with custom runtime flags and enterprise policy management. | [More →](helium.md) |
| [`hjem`](hjem.md) | implementation [`hjem`](../implementations/hjem.md) | Lightweight declarative home directory files and XDG environment manager. | [More →](hjem.md) |
| [`home`](home.md) | contract [`home`](../contracts/home.md) | Declarative user home dotfile tree, XDG directory specifications, and session environment. | [More →](home.md) |
| [`impermanence`](impermanence.md) | implementation [`impermanence`](../implementations/impermanence.md) | Ephemeral root filesystem with persistent state bind-mounts via Impermanence. | [More →](impermanence.md) |
| [`labwc`](labwc.md) | feature [`labwc`](../features/labwc.md) | Labwc stacking Wayland compositor with window manager keybindings and XDG autostart. | [More →](labwc.md) |
| [`locale`](locale.md) | feature [`locale`](../features/locale.md) | System internationalization, time zone, and language locale configuration. | [More →](locale.md) |
| [`lw`](lw.md) | implementation [`lw`](../implementations/lw.md) | Primary human user account orchestration and identity provisioning. | [More →](lw.md) |
| [`micro`](micro.md) | feature [`micro`](../features/micro.md) | Modern and intuitive terminal-based text editor with wrapped declarative configuration. | [More →](micro.md) |
| [`monitoring`](monitoring.md) | contract [`monitoring`](../contracts/monitoring.md) | Declarative metrics, logs, blackbox probing, alerting rules, and dashboard provisioning contract. | [More →](monitoring.md) |
| [`nix`](nix.md) | feature [`nix`](../features/nix.md) | Nix package manager daemon settings, binary caches, garbage collection, and nix-ld. | [More →](nix.md) |
| [`noctalia`](noctalia.md) | feature [`noctalia`](../features/noctalia.md) | Noctalia shell environment, status bar, app launcher, and wallpaper manager. | [More →](noctalia.md) |
| [`ntfy`](ntfy.md) | feature [`ntfy`](../features/ntfy.md) | Self-hosted push notification server (ntfy) with declarative admin credentials, metrics, probes, and Alertmanager wiring. | [More →](ntfy.md) |
| [`perf-monitor`](perf-monitor.md) | feature [`perf-monitor`](../features/perf-monitor.md) | Continuous Nixconf CI, Nix evaluation, binary cache latency, and cache-isolation monitoring exported to VictoriaMetrics and Grafana. | [More →](perf-monitor.md) |
| [`persistence`](persistence.md) | contract [`persistence`](../contracts/persistence.md) | Declarative state preservation across ephemeral reboots for system and user directories. | [More →](persistence.md) |
| [`rclone`](rclone.md) | implementation [`rclone`](../implementations/rclone.md) | Declarative multi-provider storage mounts, crypt/union tiering, and rclone configuration provisioning. | [More →](rclone.md) |
| [`resources`](resources.md) | contract [`resources`](../contracts/resources.md) | Declarative compute tiering, cgroups v2 limits, OOM ordering, power-aware throttling, local disk volumes, and remote storage budgets. | [More →](resources.md) |
| [`restic`](restic.md) | implementation [`restic`](../implementations/restic.md) | Multi-provider restic backup implementation backed by rclone storage slices, per-provider schedules/retention, and boot-time most-recent auto-restore. | [More →](restic.md) |
| [`reverse-proxy`](reverse-proxy.md) | contract [`reverse-proxy`](../contracts/reverse-proxy.md) | Declarative HTTP/TLS reverse proxy virtual host ingress and routing management. | [More →](reverse-proxy.md) |
| [`rex`](rex.md) | feature [`rex`](../features/rex.md) | Rex persistent terminal multiplexer, login server with Tailscale Serve remote access, and CLI tooling. | [More →](rex.md) |
| [`romm`](romm.md) | feature [`romm`](../features/romm.md) | Self-hosted retro game library manager, browser emulator (EmulatorJS), and cross-device save sync server via RomM. | [More →](romm.md) |
| [`secrets`](secrets.md) | contract [`secrets`](../contracts/secrets.md) | Declarative encrypted secrets provisioning, filesystem mounting, and permission management. | [More →](secrets.md) |
| [`snapshot`](snapshot.md) | feature [`snapshot`](../features/snapshot.md) | Atomic local Btrfs read-only snapshots paired with deduplicated restic off-site host snapshots and manual CLI triggers. | [More →](snapshot.md) |
| [`sops`](sops.md) | implementation [`sops`](../implementations/sops.md) | Declarative encrypted secrets provisioning using SOPS and age keys. | [More →](sops.md) |
| [`ssh`](ssh.md) | feature [`ssh`](../features/ssh.md) | OpenSSH server daemon hardening, authorized key distribution, and master SSH key agent shell. | [More →](ssh.md) |
| [`storage`](storage.md) | contract [`storage`](../contracts/storage.md) | Declarative multi-provider storage contract separating open driver definitions, logical providers, host/shared slices, and mount requests. | [More →](storage.md) |
| [`tack`](tack.md) | feature [`tack`](../features/tack.md) | Flake input pinning and lockfile orchestration tool. | [More →](tack.md) |
| [`tailscale`](tailscale.md) | feature [`tailscale`](../features/tailscale.md) | Tailscale WireGuard mesh VPN daemon, firewall rules, and persistent node identity. | [More →](tailscale.md) |
| [`testing`](testing.md) | — | Exported NixOS module 'testing'. | [More →](testing.md) |
| [`ttyd`](ttyd.md) | feature [`ttyd`](../features/ttyd.md) | Web terminal server bridging browser sessions to persistent tmux-backed system shells via ttyd. | [More →](ttyd.md) |
| [`uchiyomi`](uchiyomi.md) | feature [`uchiyomi`](../features/uchiyomi.md) | Self-hosted manga, manhwa, and webtoon server, reader, and downloader stack. | [More →](uchiyomi.md) |
| [`uwsm`](uwsm.md) | implementation [`uwsm`](../implementations/uwsm.md) | Universal Wayland Session Manager integration for desktop environments. | [More →](uwsm.md) |
| [`vaultwarden`](vaultwarden.md) | feature [`vaultwarden`](../features/vaultwarden.md) | Self-hosted Bitwarden compatible password manager server. | [More →](vaultwarden.md) |
| [`vivaldi`](vivaldi.md) | feature [`vivaldi`](../features/vivaldi.md) | Vivaldi web browser with Widevine and proprietary media codecs. | [More →](vivaldi.md) |
| [`vscode`](vscode.md) | feature [`vscode`](../features/vscode.md) | Visual Studio Code editor environment and persistence. | [More →](vscode.md) |
| [`wayland`](wayland.md) | contract [`wayland`](../contracts/wayland.md) | Wayland compositor registration, session targets, and graphical environment management. | [More →](wayland.md) |
| [`wifi-eduroam`](wifi-eduroam.md) | feature [`wifi-eduroam`](../features/wifi-eduroam.md) | Eduroam WPA2-Enterprise 802.1X wireless networking integration via NetworkManager. | [More →](wifi-eduroam.md) |
| [`x240`](x240.md) | host [`x240`](../hosts/x240.md) | ThinkPad Laptop Workstation (Desktop graphical workstation). | [More →](x240.md) |
| [`x240-desktop`](x240-desktop.md) | host [`x240`](../hosts/x240.md) | NixOS module exported by host 'x240'. | [More →](x240-desktop.md) |
| [`x240-disk`](x240-disk.md) | host [`x240`](../hosts/x240.md) | NixOS module exported by host 'x240'. | [More →](x240-disk.md) |
| [`x240-hardware`](x240-hardware.md) | host [`x240`](../hosts/x240.md) | NixOS module exported by host 'x240'. | [More →](x240-hardware.md) |
| [`x240-resources`](x240-resources.md) | host [`x240`](../hosts/x240.md) | NixOS module exported by host 'x240'. | [More →](x240-resources.md) |
| [`x240-system`](x240-system.md) | host [`x240`](../hosts/x240.md) | NixOS module exported by host 'x240'. | [More →](x240-system.md) |
| [`zed`](zed.md) | feature [`zed`](../features/zed.md) | Zed editor environment, declarative settings/keymaps, SSH remote presets, and wrapped CLI/LSP toolchain. | [More →](zed.md) |
