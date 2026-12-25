<h1 align="center">❄️ nixconf</h1>

<p align="center">Declarative multi-host infrastructure, contracts, and modular NixOS configuration repository powered by pure-Nix evaluation.</p>

## Architecture Overview

The repository architecture is governed by five first-class, symmetrical primitives:

- [**Hosts (`host`)**](docs/hosts/README.md): Declarative target host definitions binding concrete hardware configurations, platform architectures, active implementations, and enabled system features into bootable NixOS systems.
- [**Contracts (`contract`)**](docs/contracts/README.md): Pure contract interfaces defining shared option schemas, custom types, and configuration contracts decoupled from any specific service provider or backend implementation.
- [**Implementations (`implementation`)**](docs/implementations/README.md): Concrete capability providers satisfying contract interfaces by translating abstract capability options into provider-specific NixOS services, packages, and system configurations.
- [**Features (`feature`)**](docs/features/README.md): Reusable system configurations, applications, desktop environments, development toolchains, and services that consume contracts to integrate with the host system.
- [**Libraries (`lib`)**](docs/lib/README.md): Pure reusable helper functions, data types, calculations, and configuration presets exported across the repository.

```mermaid
flowchart TD
    Host["host<br/><i>Target Machine</i>"]
    Contract{{"contract<br/><i>Abstract Interface</i>"}}
    Implementation["implementation<br/><i>Capability Provider</i>"]
    Feature["feature<br/><i>System Service</i>"]
    Library(["lib<br/><i>Pure Helpers</i>"])

    Host -->|"consumes"| Contract
    Implementation -.->|"implements"| Contract
    Implementation -->|"consumes"| Contract
    Feature -->|"consumes"| Contract
    Contract -.->|"provides"| Library
    Implementation -.->|"provides"| Library
    Feature -.->|"provides"| Library

    click Host "docs/hosts/README.md" "Hosts Documentation"
    click Contract "docs/contracts/README.md" "Contracts Documentation"
    click Implementation "docs/implementations/README.md" "Implementations Documentation"
    click Feature "docs/features/README.md" "Features Documentation"
    click Library "docs/lib/README.md" "Library Documentation"

    classDef default fill:#1e1e2e,stroke:#cba6f7,stroke-width:2px,color:#cdd6f4;
    classDef contract fill:#181825,stroke:#89b4fa,stroke-width:2px,color:#cdd6f4;
    classDef impl fill:#181825,stroke:#a6e3a1,stroke-width:2px,color:#cdd6f4;
    classDef feat fill:#181825,stroke:#f38ba8,stroke-width:2px,color:#cdd6f4;
    classDef lib fill:#181825,stroke:#94e2d5,stroke-width:2px,color:#cdd6f4;

    class Host default;
    class Contract contract;
    class Implementation impl;
    class Feature feat;
    class Library lib;
```

<details>
<summary>Full Architecture Diagram (Click to expand)</summary>

```mermaid
flowchart TD
  subgraph cluster_contract ["contract"]
  urn__nixconf__onto__contract__auth{{"auth"}}:::contractNode
    urn__nixconf__onto__contract__backup{{"backup"}}:::contractNode
    urn__nixconf__onto__contract__default_user{{"default-user"}}:::contractNode
    urn__nixconf__onto__contract__home{{"home"}}:::contractNode
    urn__nixconf__onto__contract__monitoring{{"monitoring"}}:::contractNode
    urn__nixconf__onto__contract__persistence{{"persistence"}}:::contractNode
    urn__nixconf__onto__contract__resources{{"resources"}}:::contractNode
    urn__nixconf__onto__contract__reverse_proxy{{"reverse-proxy"}}:::contractNode
    urn__nixconf__onto__contract__secrets{{"secrets"}}:::contractNode
    urn__nixconf__onto__contract__storage{{"storage"}}:::contractNode
    urn__nixconf__onto__contract__wayland{{"wayland"}}:::contractNode
end

  subgraph cluster_feature ["feature"]
  urn__nixconf__onto__feature__antigravity("antigravity"):::featureNode
    urn__nixconf__onto__feature__attic("attic"):::featureNode
    urn__nixconf__onto__feature__audio("audio"):::featureNode
    urn__nixconf__onto__feature__bitwarden("bitwarden"):::featureNode
    urn__nixconf__onto__feature__copyparty("copyparty"):::featureNode
    urn__nixconf__onto__feature__cosmic("cosmic"):::featureNode
    urn__nixconf__onto__feature__cursor("cursor"):::featureNode
    urn__nixconf__onto__feature__direnv("direnv"):::featureNode
    urn__nixconf__onto__feature__disko("disko"):::featureNode
    urn__nixconf__onto__feature__docker("docker"):::featureNode
    urn__nixconf__onto__feature__dolphin("dolphin"):::featureNode
    urn__nixconf__onto__feature__fonts("fonts"):::featureNode
    urn__nixconf__onto__feature__foot("foot"):::featureNode
    urn__nixconf__onto__feature__git("git"):::featureNode
    urn__nixconf__onto__feature__greetd("greetd"):::featureNode
    urn__nixconf__onto__feature__helium("helium"):::featureNode
    urn__nixconf__onto__feature__labwc("labwc"):::featureNode
    urn__nixconf__onto__feature__locale("locale"):::featureNode
    urn__nixconf__onto__feature__micro("micro"):::featureNode
    urn__nixconf__onto__feature__nix("nix"):::featureNode
    urn__nixconf__onto__feature__noctalia("noctalia"):::featureNode
    urn__nixconf__onto__feature__ntfy("ntfy"):::featureNode
    urn__nixconf__onto__feature__perf_monitor("perf-monitor"):::featureNode
    urn__nixconf__onto__feature__rex("rex"):::featureNode
    urn__nixconf__onto__feature__romm("romm"):::featureNode
    urn__nixconf__onto__feature__snapshot("snapshot"):::featureNode
    urn__nixconf__onto__feature__ssh("ssh"):::featureNode
    urn__nixconf__onto__feature__tack("tack"):::featureNode
    urn__nixconf__onto__feature__tailscale("tailscale"):::featureNode
    urn__nixconf__onto__feature__ttyd("ttyd"):::featureNode
    urn__nixconf__onto__feature__uchiyomi("uchiyomi"):::featureNode
    urn__nixconf__onto__feature__user("user"):::featureNode
    urn__nixconf__onto__feature__vaultwarden("vaultwarden"):::featureNode
    urn__nixconf__onto__feature__vivaldi("vivaldi"):::featureNode
    urn__nixconf__onto__feature__vscode("vscode"):::featureNode
    urn__nixconf__onto__feature__wifi_eduroam("wifi-eduroam"):::featureNode
    urn__nixconf__onto__feature__zed("zed"):::featureNode
end

  subgraph cluster_host ["host"]
  urn__nixconf__onto__host__astrolabe(["astrolabe"]):::hostNode
    urn__nixconf__onto__host__x240(["x240"]):::hostNode
end

  subgraph cluster_implementation ["implementation"]
  urn__nixconf__onto__implementation__alloy["alloy"]:::implNode
    urn__nixconf__onto__implementation__authelia["authelia"]:::implNode
    urn__nixconf__onto__implementation__caddy["caddy"]:::implNode
    urn__nixconf__onto__implementation__cgroups["cgroups"]:::implNode
    urn__nixconf__onto__implementation__grafana["grafana"]:::implNode
    urn__nixconf__onto__implementation__hjem["hjem"]:::implNode
    urn__nixconf__onto__implementation__impermanence["impermanence"]:::implNode
    urn__nixconf__onto__implementation__lw["lw"]:::implNode
    urn__nixconf__onto__implementation__rclone["rclone"]:::implNode
    urn__nixconf__onto__implementation__restic["restic"]:::implNode
    urn__nixconf__onto__implementation__sops["sops"]:::implNode
    urn__nixconf__onto__implementation__uwsm["uwsm"]:::implNode
end

  subgraph cluster_lib ["lib"]
  urn__nixconf__onto__lib__attic["attic"]:::defaultNode
    urn__nixconf__onto__lib__auth["auth"]:::defaultNode
    urn__nixconf__onto__lib__backup["backup"]:::defaultNode
    urn__nixconf__onto__lib__bitwarden["bitwarden"]:::defaultNode
    urn__nixconf__onto__lib__ci["ci"]:::defaultNode
    urn__nixconf__onto__lib__default_user["default-user"]:::defaultNode
    urn__nixconf__onto__lib__disko["disko"]:::defaultNode
    urn__nixconf__onto__lib__docs["docs"]:::defaultNode
    urn__nixconf__onto__lib__graph["graph"]:::defaultNode
    urn__nixconf__onto__lib__home["home"]:::defaultNode
    urn__nixconf__onto__lib__lw["lw"]:::defaultNode
    urn__nixconf__onto__lib__monitoring["monitoring"]:::defaultNode
    urn__nixconf__onto__lib__persistence["persistence"]:::defaultNode
    urn__nixconf__onto__lib__primitive["primitive"]:::defaultNode
    urn__nixconf__onto__lib__resources["resources"]:::defaultNode
    urn__nixconf__onto__lib__reverse_proxy["reverse-proxy"]:::defaultNode
    urn__nixconf__onto__lib__secrets["secrets"]:::defaultNode
    urn__nixconf__onto__lib__sops["sops"]:::defaultNode
    urn__nixconf__onto__lib__storage["storage"]:::defaultNode
    urn__nixconf__onto__lib__user["user"]:::defaultNode
    urn__nixconf__onto__lib__wayland["wayland"]:::defaultNode
end

  urn__nixconf__onto__feature__antigravity -.->|consumes| urn__nixconf__onto__contract__backup
    urn__nixconf__onto__feature__antigravity -.->|consumes| urn__nixconf__onto__contract__home
    urn__nixconf__onto__feature__antigravity -.->|consumes| urn__nixconf__onto__contract__monitoring
    urn__nixconf__onto__feature__antigravity -.->|consumes| urn__nixconf__onto__contract__persistence
    urn__nixconf__onto__feature__antigravity -.->|consumes| urn__nixconf__onto__contract__resources
    urn__nixconf__onto__feature__antigravity -.->|consumes| urn__nixconf__onto__contract__reverse_proxy
    urn__nixconf__onto__feature__antigravity -.->|consumes| urn__nixconf__onto__contract__secrets
    urn__nixconf__onto__feature__attic -.->|consumes| urn__nixconf__onto__contract__monitoring
    urn__nixconf__onto__feature__attic -.->|consumes| urn__nixconf__onto__contract__persistence
    urn__nixconf__onto__feature__attic -.->|consumes| urn__nixconf__onto__contract__resources
    urn__nixconf__onto__feature__attic -.->|consumes| urn__nixconf__onto__contract__reverse_proxy
    urn__nixconf__onto__feature__attic -.->|consumes| urn__nixconf__onto__contract__secrets
    urn__nixconf__onto__feature__bitwarden -.->|consumes| urn__nixconf__onto__contract__persistence
    urn__nixconf__onto__feature__copyparty -.->|consumes| urn__nixconf__onto__contract__backup
    urn__nixconf__onto__feature__copyparty -.->|consumes| urn__nixconf__onto__contract__monitoring
    urn__nixconf__onto__feature__copyparty -.->|consumes| urn__nixconf__onto__contract__persistence
    urn__nixconf__onto__feature__copyparty -.->|consumes| urn__nixconf__onto__contract__resources
    urn__nixconf__onto__feature__copyparty -.->|consumes| urn__nixconf__onto__contract__reverse_proxy
    urn__nixconf__onto__feature__copyparty -.->|consumes| urn__nixconf__onto__contract__storage
    urn__nixconf__onto__feature__direnv -.->|consumes| urn__nixconf__onto__contract__persistence
    urn__nixconf__onto__feature__disko -.->|consumes| urn__nixconf__onto__contract__monitoring
    urn__nixconf__onto__feature__docker -.->|consumes| urn__nixconf__onto__contract__monitoring
    urn__nixconf__onto__feature__docker -.->|consumes| urn__nixconf__onto__contract__persistence
    urn__nixconf__onto__feature__docker -.->|consumes| urn__nixconf__onto__contract__resources
    urn__nixconf__onto__feature__dolphin -.->|consumes| urn__nixconf__onto__contract__persistence
    urn__nixconf__onto__feature__foot -.->|consumes| urn__nixconf__onto__contract__home
    urn__nixconf__onto__feature__foot -.->|consumes| urn__nixconf__onto__contract__persistence
    urn__nixconf__onto__feature__git -.->|consumes| urn__nixconf__onto__contract__home
    urn__nixconf__onto__feature__labwc -.->|consumes| urn__nixconf__onto__contract__home
    urn__nixconf__onto__feature__labwc -.->|consumes| urn__nixconf__onto__contract__persistence
    urn__nixconf__onto__feature__labwc -.->|consumes| urn__nixconf__onto__contract__wayland
    urn__nixconf__onto__feature__locale -.->|consumes| urn__nixconf__onto__contract__home
    urn__nixconf__onto__feature__nix -.->|consumes| urn__nixconf__onto__contract__monitoring
    urn__nixconf__onto__feature__nix -.->|consumes| urn__nixconf__onto__contract__persistence
    urn__nixconf__onto__feature__nix -.->|consumes| urn__nixconf__onto__contract__resources
    urn__nixconf__onto__feature__nix -.->|consumes| urn__nixconf__onto__contract__secrets
    urn__nixconf__onto__feature__noctalia -.->|consumes| urn__nixconf__onto__contract__persistence
    urn__nixconf__onto__feature__ntfy -.->|consumes| urn__nixconf__onto__contract__monitoring
    urn__nixconf__onto__feature__ntfy -.->|consumes| urn__nixconf__onto__contract__persistence
    urn__nixconf__onto__feature__ntfy -.->|consumes| urn__nixconf__onto__contract__resources
    urn__nixconf__onto__feature__ntfy -.->|consumes| urn__nixconf__onto__contract__reverse_proxy
    urn__nixconf__onto__feature__ntfy -.->|consumes| urn__nixconf__onto__contract__secrets
    urn__nixconf__onto__feature__perf_monitor -.->|consumes| urn__nixconf__onto__contract__monitoring
    urn__nixconf__onto__feature__perf_monitor -.->|consumes| urn__nixconf__onto__contract__resources
    urn__nixconf__onto__feature__rex -.->|consumes| urn__nixconf__onto__contract__monitoring
    urn__nixconf__onto__feature__rex -.->|consumes| urn__nixconf__onto__contract__persistence
    urn__nixconf__onto__feature__rex -.->|consumes| urn__nixconf__onto__contract__resources
    urn__nixconf__onto__feature__romm -.->|consumes| urn__nixconf__onto__contract__backup
    urn__nixconf__onto__feature__romm -.->|consumes| urn__nixconf__onto__contract__monitoring
    urn__nixconf__onto__feature__romm -.->|consumes| urn__nixconf__onto__contract__persistence
    urn__nixconf__onto__feature__romm -.->|consumes| urn__nixconf__onto__contract__resources
    urn__nixconf__onto__feature__romm -.->|consumes| urn__nixconf__onto__contract__reverse_proxy
    urn__nixconf__onto__feature__romm -.->|consumes| urn__nixconf__onto__contract__secrets
    urn__nixconf__onto__feature__romm -.->|consumes| urn__nixconf__onto__contract__storage
    urn__nixconf__onto__feature__snapshot -.->|consumes| urn__nixconf__onto__contract__monitoring
    urn__nixconf__onto__feature__snapshot -.->|consumes| urn__nixconf__onto__contract__persistence
    urn__nixconf__onto__feature__snapshot -.->|consumes| urn__nixconf__onto__contract__resources
    urn__nixconf__onto__feature__snapshot -.->|consumes| urn__nixconf__onto__contract__secrets
    urn__nixconf__onto__feature__snapshot -.->|consumes| urn__nixconf__onto__contract__storage
    urn__nixconf__onto__feature__ssh -.->|consumes| urn__nixconf__onto__contract__monitoring
    urn__nixconf__onto__feature__ssh -.->|consumes| urn__nixconf__onto__contract__persistence
    urn__nixconf__onto__feature__ssh -.->|consumes| urn__nixconf__onto__contract__resources
    urn__nixconf__onto__feature__ssh -.->|consumes| urn__nixconf__onto__contract__secrets
    urn__nixconf__onto__feature__tailscale -.->|consumes| urn__nixconf__onto__contract__monitoring
    urn__nixconf__onto__feature__tailscale -.->|consumes| urn__nixconf__onto__contract__persistence
    urn__nixconf__onto__feature__tailscale -.->|consumes| urn__nixconf__onto__contract__resources
    urn__nixconf__onto__feature__ttyd -.->|consumes| urn__nixconf__onto__contract__monitoring
    urn__nixconf__onto__feature__ttyd -.->|consumes| urn__nixconf__onto__contract__resources
    urn__nixconf__onto__feature__ttyd -.->|consumes| urn__nixconf__onto__contract__reverse_proxy
    urn__nixconf__onto__feature__uchiyomi -.->|consumes| urn__nixconf__onto__contract__backup
    urn__nixconf__onto__feature__uchiyomi -.->|consumes| urn__nixconf__onto__contract__monitoring
    urn__nixconf__onto__feature__uchiyomi -.->|consumes| urn__nixconf__onto__contract__persistence
    urn__nixconf__onto__feature__uchiyomi -.->|consumes| urn__nixconf__onto__contract__resources
    urn__nixconf__onto__feature__uchiyomi -.->|consumes| urn__nixconf__onto__contract__reverse_proxy
    urn__nixconf__onto__feature__uchiyomi -.->|consumes| urn__nixconf__onto__contract__storage
    urn__nixconf__onto__feature__vaultwarden -.->|consumes| urn__nixconf__onto__contract__backup
    urn__nixconf__onto__feature__vaultwarden -.->|consumes| urn__nixconf__onto__contract__monitoring
    urn__nixconf__onto__feature__vaultwarden -.->|consumes| urn__nixconf__onto__contract__persistence
    urn__nixconf__onto__feature__vaultwarden -.->|consumes| urn__nixconf__onto__contract__resources
    urn__nixconf__onto__feature__vaultwarden -.->|consumes| urn__nixconf__onto__contract__reverse_proxy
    urn__nixconf__onto__feature__vivaldi -.->|consumes| urn__nixconf__onto__contract__persistence
    urn__nixconf__onto__feature__vscode -.->|consumes| urn__nixconf__onto__contract__persistence
    urn__nixconf__onto__feature__wifi_eduroam -.->|consumes| urn__nixconf__onto__contract__secrets
    urn__nixconf__onto__feature__zed -.->|consumes| urn__nixconf__onto__contract__home
    urn__nixconf__onto__feature__zed -.->|consumes| urn__nixconf__onto__contract__persistence
    urn__nixconf__onto__host__astrolabe -.->|consumes| urn__nixconf__onto__contract__monitoring
    urn__nixconf__onto__host__astrolabe -.->|consumes| urn__nixconf__onto__contract__resources
    urn__nixconf__onto__host__astrolabe -.->|consumes| urn__nixconf__onto__contract__reverse_proxy
    urn__nixconf__onto__host__astrolabe -->|imports| urn__nixconf__onto__feature__antigravity
    urn__nixconf__onto__host__astrolabe -->|imports| urn__nixconf__onto__feature__attic
    urn__nixconf__onto__host__astrolabe -->|imports| urn__nixconf__onto__feature__bitwarden
    urn__nixconf__onto__host__astrolabe -->|imports| urn__nixconf__onto__feature__copyparty
    urn__nixconf__onto__host__astrolabe -->|imports| urn__nixconf__onto__feature__direnv
    urn__nixconf__onto__host__astrolabe -->|imports| urn__nixconf__onto__feature__disko
    urn__nixconf__onto__host__astrolabe -->|imports| urn__nixconf__onto__feature__git
    urn__nixconf__onto__host__astrolabe -->|imports| urn__nixconf__onto__feature__locale
    urn__nixconf__onto__host__astrolabe -->|imports| urn__nixconf__onto__feature__micro
    urn__nixconf__onto__host__astrolabe -->|imports| urn__nixconf__onto__feature__nix
    urn__nixconf__onto__host__astrolabe -->|imports| urn__nixconf__onto__feature__ntfy
    urn__nixconf__onto__host__astrolabe -->|imports| urn__nixconf__onto__feature__perf_monitor
    urn__nixconf__onto__host__astrolabe -->|imports| urn__nixconf__onto__feature__rex
    urn__nixconf__onto__host__astrolabe -->|imports| urn__nixconf__onto__feature__romm
    urn__nixconf__onto__host__astrolabe -->|imports| urn__nixconf__onto__feature__snapshot
    urn__nixconf__onto__host__astrolabe -->|imports| urn__nixconf__onto__feature__ssh
    urn__nixconf__onto__host__astrolabe -->|imports| urn__nixconf__onto__feature__tack
    urn__nixconf__onto__host__astrolabe -->|imports| urn__nixconf__onto__feature__tailscale
    urn__nixconf__onto__host__astrolabe -->|imports| urn__nixconf__onto__feature__ttyd
    urn__nixconf__onto__host__astrolabe -->|imports| urn__nixconf__onto__feature__uchiyomi
    urn__nixconf__onto__host__astrolabe -->|imports| urn__nixconf__onto__feature__vaultwarden
    urn__nixconf__onto__host__astrolabe -->|imports| urn__nixconf__onto__implementation__authelia
    urn__nixconf__onto__host__astrolabe -->|imports| urn__nixconf__onto__implementation__caddy
    urn__nixconf__onto__host__astrolabe -->|imports| urn__nixconf__onto__implementation__cgroups
    urn__nixconf__onto__host__astrolabe -->|imports| urn__nixconf__onto__implementation__grafana
    urn__nixconf__onto__host__astrolabe -->|imports| urn__nixconf__onto__implementation__hjem
    urn__nixconf__onto__host__astrolabe -->|imports| urn__nixconf__onto__implementation__impermanence
    urn__nixconf__onto__host__astrolabe -->|imports| urn__nixconf__onto__implementation__lw
    urn__nixconf__onto__host__astrolabe -->|imports| urn__nixconf__onto__implementation__rclone
    urn__nixconf__onto__host__astrolabe -->|imports| urn__nixconf__onto__implementation__restic
    urn__nixconf__onto__host__astrolabe -->|imports| urn__nixconf__onto__implementation__sops
    urn__nixconf__onto__host__x240 -.->|consumes| urn__nixconf__onto__contract__backup
    urn__nixconf__onto__host__x240 -.->|consumes| urn__nixconf__onto__contract__monitoring
    urn__nixconf__onto__host__x240 -.->|consumes| urn__nixconf__onto__contract__resources
    urn__nixconf__onto__host__x240 -.->|consumes| urn__nixconf__onto__contract__secrets
    urn__nixconf__onto__host__x240 -->|imports| urn__nixconf__onto__feature__antigravity
    urn__nixconf__onto__host__x240 -->|imports| urn__nixconf__onto__feature__audio
    urn__nixconf__onto__host__x240 -->|imports| urn__nixconf__onto__feature__bitwarden
    urn__nixconf__onto__host__x240 -->|imports| urn__nixconf__onto__feature__cursor
    urn__nixconf__onto__host__x240 -->|imports| urn__nixconf__onto__feature__direnv
    urn__nixconf__onto__host__x240 -->|imports| urn__nixconf__onto__feature__disko
    urn__nixconf__onto__host__x240 -->|imports| urn__nixconf__onto__feature__docker
    urn__nixconf__onto__host__x240 -->|imports| urn__nixconf__onto__feature__dolphin
    urn__nixconf__onto__host__x240 -->|imports| urn__nixconf__onto__feature__fonts
    urn__nixconf__onto__host__x240 -->|imports| urn__nixconf__onto__feature__foot
    urn__nixconf__onto__host__x240 -->|imports| urn__nixconf__onto__feature__git
    urn__nixconf__onto__host__x240 -->|imports| urn__nixconf__onto__feature__greetd
    urn__nixconf__onto__host__x240 -->|imports| urn__nixconf__onto__feature__labwc
    urn__nixconf__onto__host__x240 -->|imports| urn__nixconf__onto__feature__locale
    urn__nixconf__onto__host__x240 -->|imports| urn__nixconf__onto__feature__micro
    urn__nixconf__onto__host__x240 -->|imports| urn__nixconf__onto__feature__nix
    urn__nixconf__onto__host__x240 -->|imports| urn__nixconf__onto__feature__noctalia
    urn__nixconf__onto__host__x240 -->|imports| urn__nixconf__onto__feature__rex
    urn__nixconf__onto__host__x240 -->|imports| urn__nixconf__onto__feature__ssh
    urn__nixconf__onto__host__x240 -->|imports| urn__nixconf__onto__feature__tack
    urn__nixconf__onto__host__x240 -->|imports| urn__nixconf__onto__feature__tailscale
    urn__nixconf__onto__host__x240 -->|imports| urn__nixconf__onto__feature__vivaldi
    urn__nixconf__onto__host__x240 -->|imports| urn__nixconf__onto__feature__vscode
    urn__nixconf__onto__host__x240 -->|imports| urn__nixconf__onto__feature__wifi_eduroam
    urn__nixconf__onto__host__x240 -->|imports| urn__nixconf__onto__feature__zed
    urn__nixconf__onto__host__x240 -->|imports| urn__nixconf__onto__implementation__alloy
    urn__nixconf__onto__host__x240 -->|imports| urn__nixconf__onto__implementation__cgroups
    urn__nixconf__onto__host__x240 -->|imports| urn__nixconf__onto__implementation__hjem
    urn__nixconf__onto__host__x240 -->|imports| urn__nixconf__onto__implementation__impermanence
    urn__nixconf__onto__host__x240 -->|imports| urn__nixconf__onto__implementation__lw
    urn__nixconf__onto__host__x240 -->|imports| urn__nixconf__onto__implementation__rclone
    urn__nixconf__onto__host__x240 -->|imports| urn__nixconf__onto__implementation__restic
    urn__nixconf__onto__host__x240 -->|imports| urn__nixconf__onto__implementation__sops
    urn__nixconf__onto__host__x240 -->|imports| urn__nixconf__onto__implementation__uwsm
    urn__nixconf__onto__implementation__alloy -.->|consumes| urn__nixconf__onto__contract__backup
    urn__nixconf__onto__implementation__alloy -.->|consumes| urn__nixconf__onto__contract__persistence
    urn__nixconf__onto__implementation__alloy -.->|consumes| urn__nixconf__onto__contract__resources
    urn__nixconf__onto__implementation__alloy -.->|consumes| urn__nixconf__onto__contract__reverse_proxy
    urn__nixconf__onto__implementation__alloy ==>|implements| urn__nixconf__onto__contract__monitoring
    urn__nixconf__onto__implementation__authelia -.->|consumes| urn__nixconf__onto__contract__auth
    urn__nixconf__onto__implementation__authelia -.->|consumes| urn__nixconf__onto__contract__backup
    urn__nixconf__onto__implementation__authelia -.->|consumes| urn__nixconf__onto__contract__monitoring
    urn__nixconf__onto__implementation__authelia -.->|consumes| urn__nixconf__onto__contract__persistence
    urn__nixconf__onto__implementation__authelia -.->|consumes| urn__nixconf__onto__contract__resources
    urn__nixconf__onto__implementation__authelia -.->|consumes| urn__nixconf__onto__contract__reverse_proxy
    urn__nixconf__onto__implementation__authelia -.->|consumes| urn__nixconf__onto__contract__secrets
    urn__nixconf__onto__implementation__authelia ==>|implements| urn__nixconf__onto__contract__auth
    urn__nixconf__onto__implementation__caddy -.->|consumes| urn__nixconf__onto__contract__monitoring
    urn__nixconf__onto__implementation__caddy -.->|consumes| urn__nixconf__onto__contract__persistence
    urn__nixconf__onto__implementation__caddy -.->|consumes| urn__nixconf__onto__contract__resources
    urn__nixconf__onto__implementation__caddy -.->|consumes| urn__nixconf__onto__contract__reverse_proxy
    urn__nixconf__onto__implementation__caddy ==>|implements| urn__nixconf__onto__contract__reverse_proxy
    urn__nixconf__onto__implementation__cgroups -.->|consumes| urn__nixconf__onto__contract__backup
    urn__nixconf__onto__implementation__cgroups -.->|consumes| urn__nixconf__onto__contract__monitoring
    urn__nixconf__onto__implementation__cgroups -.->|consumes| urn__nixconf__onto__contract__resources
    urn__nixconf__onto__implementation__cgroups -.->|consumes| urn__nixconf__onto__contract__storage
    urn__nixconf__onto__implementation__cgroups ==>|implements| urn__nixconf__onto__contract__resources
    urn__nixconf__onto__implementation__grafana -.->|consumes| urn__nixconf__onto__contract__auth
    urn__nixconf__onto__implementation__grafana -.->|consumes| urn__nixconf__onto__contract__backup
    urn__nixconf__onto__implementation__grafana -.->|consumes| urn__nixconf__onto__contract__monitoring
    urn__nixconf__onto__implementation__grafana -.->|consumes| urn__nixconf__onto__contract__persistence
    urn__nixconf__onto__implementation__grafana -.->|consumes| urn__nixconf__onto__contract__resources
    urn__nixconf__onto__implementation__grafana -.->|consumes| urn__nixconf__onto__contract__reverse_proxy
    urn__nixconf__onto__implementation__grafana -.->|consumes| urn__nixconf__onto__contract__secrets
    urn__nixconf__onto__implementation__grafana ==>|implements| urn__nixconf__onto__contract__monitoring
    urn__nixconf__onto__implementation__hjem ==>|implements| urn__nixconf__onto__contract__home
    urn__nixconf__onto__implementation__impermanence -.->|consumes| urn__nixconf__onto__contract__monitoring
    urn__nixconf__onto__implementation__impermanence ==>|implements| urn__nixconf__onto__contract__persistence
    urn__nixconf__onto__implementation__lw -.->|consumes| urn__nixconf__onto__contract__default_user
    urn__nixconf__onto__implementation__lw -.->|consumes| urn__nixconf__onto__contract__home
    urn__nixconf__onto__implementation__lw -.->|consumes| urn__nixconf__onto__contract__persistence
    urn__nixconf__onto__implementation__lw -.->|consumes| urn__nixconf__onto__contract__secrets
    urn__nixconf__onto__implementation__lw ==>|implements| urn__nixconf__onto__contract__default_user
    urn__nixconf__onto__implementation__rclone -.->|consumes| urn__nixconf__onto__contract__backup
    urn__nixconf__onto__implementation__rclone -.->|consumes| urn__nixconf__onto__contract__monitoring
    urn__nixconf__onto__implementation__rclone -.->|consumes| urn__nixconf__onto__contract__persistence
    urn__nixconf__onto__implementation__rclone -.->|consumes| urn__nixconf__onto__contract__resources
    urn__nixconf__onto__implementation__rclone -.->|consumes| urn__nixconf__onto__contract__secrets
    urn__nixconf__onto__implementation__rclone ==>|implements| urn__nixconf__onto__contract__storage
    urn__nixconf__onto__implementation__restic -.->|consumes| urn__nixconf__onto__contract__backup
    urn__nixconf__onto__implementation__restic -.->|consumes| urn__nixconf__onto__contract__monitoring
    urn__nixconf__onto__implementation__restic -.->|consumes| urn__nixconf__onto__contract__persistence
    urn__nixconf__onto__implementation__restic -.->|consumes| urn__nixconf__onto__contract__resources
    urn__nixconf__onto__implementation__restic -.->|consumes| urn__nixconf__onto__contract__secrets
    urn__nixconf__onto__implementation__restic -.->|consumes| urn__nixconf__onto__contract__storage
    urn__nixconf__onto__implementation__restic ==>|implements| urn__nixconf__onto__contract__backup
    urn__nixconf__onto__implementation__sops -.->|consumes| urn__nixconf__onto__contract__secrets
    urn__nixconf__onto__implementation__sops ==>|implements| urn__nixconf__onto__contract__secrets
    urn__nixconf__onto__implementation__uwsm ==>|implements| urn__nixconf__onto__contract__wayland

    click urn__nixconf__onto__contract__auth href "docs/contracts/auth.md" "auth"
    click urn__nixconf__onto__contract__backup href "docs/contracts/backup.md" "backup"
    click urn__nixconf__onto__contract__default_user href "docs/contracts/default-user.md" "default-user"
    click urn__nixconf__onto__contract__home href "docs/contracts/home.md" "home"
    click urn__nixconf__onto__contract__monitoring href "docs/contracts/monitoring.md" "monitoring"
    click urn__nixconf__onto__contract__persistence href "docs/contracts/persistence.md" "persistence"
    click urn__nixconf__onto__contract__resources href "docs/contracts/resources.md" "resources"
    click urn__nixconf__onto__contract__reverse_proxy href "docs/contracts/reverse-proxy.md" "reverse-proxy"
    click urn__nixconf__onto__contract__secrets href "docs/contracts/secrets.md" "secrets"
    click urn__nixconf__onto__contract__storage href "docs/contracts/storage.md" "storage"
    click urn__nixconf__onto__contract__wayland href "docs/contracts/wayland.md" "wayland"
    click urn__nixconf__onto__feature__antigravity href "docs/features/antigravity.md" "antigravity"
    click urn__nixconf__onto__feature__attic href "docs/features/attic.md" "attic"
    click urn__nixconf__onto__feature__audio href "docs/features/audio.md" "audio"
    click urn__nixconf__onto__feature__bitwarden href "docs/features/bitwarden.md" "bitwarden"
    click urn__nixconf__onto__feature__copyparty href "docs/features/copyparty.md" "copyparty"
    click urn__nixconf__onto__feature__cosmic href "docs/features/cosmic.md" "cosmic"
    click urn__nixconf__onto__feature__cursor href "docs/features/cursor.md" "cursor"
    click urn__nixconf__onto__feature__direnv href "docs/features/direnv.md" "direnv"
    click urn__nixconf__onto__feature__disko href "docs/features/disko.md" "disko"
    click urn__nixconf__onto__feature__docker href "docs/features/docker.md" "docker"
    click urn__nixconf__onto__feature__dolphin href "docs/features/dolphin.md" "dolphin"
    click urn__nixconf__onto__feature__fonts href "docs/features/fonts.md" "fonts"
    click urn__nixconf__onto__feature__foot href "docs/features/foot.md" "foot"
    click urn__nixconf__onto__feature__git href "docs/features/git.md" "git"
    click urn__nixconf__onto__feature__greetd href "docs/features/greetd.md" "greetd"
    click urn__nixconf__onto__feature__helium href "docs/features/helium.md" "helium"
    click urn__nixconf__onto__feature__labwc href "docs/features/labwc.md" "labwc"
    click urn__nixconf__onto__feature__locale href "docs/features/locale.md" "locale"
    click urn__nixconf__onto__feature__micro href "docs/features/micro.md" "micro"
    click urn__nixconf__onto__feature__nix href "docs/features/nix.md" "nix"
    click urn__nixconf__onto__feature__noctalia href "docs/features/noctalia.md" "noctalia"
    click urn__nixconf__onto__feature__ntfy href "docs/features/ntfy.md" "ntfy"
    click urn__nixconf__onto__feature__perf_monitor href "docs/features/perf-monitor.md" "perf-monitor"
    click urn__nixconf__onto__feature__rex href "docs/features/rex.md" "rex"
    click urn__nixconf__onto__feature__romm href "docs/features/romm.md" "romm"
    click urn__nixconf__onto__feature__snapshot href "docs/features/snapshot.md" "snapshot"
    click urn__nixconf__onto__feature__ssh href "docs/features/ssh.md" "ssh"
    click urn__nixconf__onto__feature__tack href "docs/features/tack.md" "tack"
    click urn__nixconf__onto__feature__tailscale href "docs/features/tailscale.md" "tailscale"
    click urn__nixconf__onto__feature__ttyd href "docs/features/ttyd.md" "ttyd"
    click urn__nixconf__onto__feature__uchiyomi href "docs/features/uchiyomi.md" "uchiyomi"
    click urn__nixconf__onto__feature__user href "docs/features/user.md" "user"
    click urn__nixconf__onto__feature__vaultwarden href "docs/features/vaultwarden.md" "vaultwarden"
    click urn__nixconf__onto__feature__vivaldi href "docs/features/vivaldi.md" "vivaldi"
    click urn__nixconf__onto__feature__vscode href "docs/features/vscode.md" "vscode"
    click urn__nixconf__onto__feature__wifi_eduroam href "docs/features/wifi-eduroam.md" "wifi-eduroam"
    click urn__nixconf__onto__feature__zed href "docs/features/zed.md" "zed"
    click urn__nixconf__onto__host__astrolabe href "docs/hosts/astrolabe.md" "astrolabe"
    click urn__nixconf__onto__host__x240 href "docs/hosts/x240.md" "x240"
    click urn__nixconf__onto__implementation__alloy href "docs/implementations/alloy.md" "alloy"
    click urn__nixconf__onto__implementation__authelia href "docs/implementations/authelia.md" "authelia"
    click urn__nixconf__onto__implementation__caddy href "docs/implementations/caddy.md" "caddy"
    click urn__nixconf__onto__implementation__cgroups href "docs/implementations/cgroups.md" "cgroups"
    click urn__nixconf__onto__implementation__grafana href "docs/implementations/grafana.md" "grafana"
    click urn__nixconf__onto__implementation__hjem href "docs/implementations/hjem.md" "hjem"
    click urn__nixconf__onto__implementation__impermanence href "docs/implementations/impermanence.md" "impermanence"
    click urn__nixconf__onto__implementation__lw href "docs/implementations/lw.md" "lw"
    click urn__nixconf__onto__implementation__rclone href "docs/implementations/rclone.md" "rclone"
    click urn__nixconf__onto__implementation__restic href "docs/implementations/restic.md" "restic"
    click urn__nixconf__onto__implementation__sops href "docs/implementations/sops.md" "sops"
    click urn__nixconf__onto__implementation__uwsm href "docs/implementations/uwsm.md" "uwsm"
    click urn__nixconf__onto__lib__attic href "docs/lib/attic.md" "attic"
    click urn__nixconf__onto__lib__auth href "docs/lib/auth.md" "auth"
    click urn__nixconf__onto__lib__backup href "docs/lib/backup.md" "backup"
    click urn__nixconf__onto__lib__bitwarden href "docs/lib/bitwarden.md" "bitwarden"
    click urn__nixconf__onto__lib__ci href "docs/lib/ci.md" "ci"
    click urn__nixconf__onto__lib__default_user href "docs/lib/default-user.md" "default-user"
    click urn__nixconf__onto__lib__disko href "docs/lib/disko.md" "disko"
    click urn__nixconf__onto__lib__docs href "docs/lib/docs.md" "docs"
    click urn__nixconf__onto__lib__graph href "docs/lib/graph.md" "graph"
    click urn__nixconf__onto__lib__home href "docs/lib/home.md" "home"
    click urn__nixconf__onto__lib__lw href "docs/lib/lw.md" "lw"
    click urn__nixconf__onto__lib__monitoring href "docs/lib/monitoring.md" "monitoring"
    click urn__nixconf__onto__lib__persistence href "docs/lib/persistence.md" "persistence"
    click urn__nixconf__onto__lib__primitive href "docs/lib/primitive.md" "primitive"
    click urn__nixconf__onto__lib__resources href "docs/lib/resources.md" "resources"
    click urn__nixconf__onto__lib__reverse_proxy href "docs/lib/reverse-proxy.md" "reverse-proxy"
    click urn__nixconf__onto__lib__secrets href "docs/lib/secrets.md" "secrets"
    click urn__nixconf__onto__lib__sops href "docs/lib/sops.md" "sops"
    click urn__nixconf__onto__lib__storage href "docs/lib/storage.md" "storage"
    click urn__nixconf__onto__lib__user href "docs/lib/user.md" "user"
    click urn__nixconf__onto__lib__wayland href "docs/lib/wayland.md" "wayland"

  %% Semantic Visual Classes
  classDef hostNode fill:#1e293b,stroke:#38bdf8,stroke-width:2px,color:#f8fafc;
  classDef contractNode fill:#1e1b4b,stroke:#818cf8,stroke-width:2px,color:#f8fafc;
  classDef implNode fill:#0f172a,stroke:#34d399,stroke-width:2px,color:#f8fafc;
  classDef featureNode fill:#134e4a,stroke:#2dd4bf,stroke-width:2px,color:#f8fafc;
  classDef optNode fill:#422006,stroke:#facc15,stroke-width:1px,color:#fefce8;
  classDef typeNode fill:#3b0764,stroke:#c084fc,stroke-width:1px,color:#faf5ff;
  classDef pkgNode fill:#4c0519,stroke:#fb7185,stroke-width:1px,color:#fff1f2;
  classDef devShellNode fill:#451a03,stroke:#fb923c,stroke-width:1px,color:#fff7ed;
  classDef drvNode fill:#18181b,stroke:#a1a1aa,stroke-width:1px,color:#f4f4f5;
  classDef defaultNode fill:#1e293b,stroke:#64748b,stroke-width:1px,color:#f8fafc;
```

</details>

## Core Nix Stack

The repository infrastructure is structured around four foundational components:

- **`tack`**: Declarative input pinning and lockfile orchestration tool (`.tack/pins.toml` and `.tack/pins.lock.json`), decoupling external flake inputs from repository code while enabling deterministic updates:
  ```bash
  # Update all pinned inputs
  tack update

  # Update a specific pinned input
  tack update nixpkgs

  # Add a new input pin
  tack add github:owner/repo

  # Remove an input pin
  tack rm repo
  ```

- **`flake.nix`**: Minimal transparent entrypoint evaluating flake inputs via `import ./.tack`.

- **`flake-parts`**: Hercules CI modular framework (`mkFlake`) partitioning options, per-system packages, devshells, and automated checks.

- **`import-tree`**: Automated dendritic module discovery that recursively scans and imports all `.nix` files under `primitives/`, `meta/`, and `modules/` as top-level flake-parts modules.

## Configuration Catalog

<details>
<summary><h3>Primitives</h3></summary>

Foundational structural primitives governing repository architecture, typing, and outputs. Declared in `primitives/`. See [Primitives Documentation](docs/primitives/README.md).

| Primitive | Description | Instances | Docs |
| :--- | :--- | :--- | :--- |
| [`contract`](docs/contracts/README.md) | Pure contract interfaces defining shared option schemas, custom types, and configuration contracts decoupled from any specific service provider or backend implementation. | 11 | [More →](docs/contracts/README.md) |
| [`feature`](docs/features/README.md) | Reusable system configurations, applications, desktop environments, development toolchains, and services that consume contracts to integrate with the host system. | 37 | [More →](docs/features/README.md) |
| [`host`](docs/hosts/README.md) | Declarative target host definitions binding concrete hardware configurations, platform architectures, active implementations, and enabled system features into bootable NixOS systems. | 2 | [More →](docs/hosts/README.md) |
| [`implementation`](docs/implementations/README.md) | Concrete capability providers satisfying contract interfaces by translating abstract capability options into provider-specific NixOS services, packages, and system configurations. | 12 | [More →](docs/implementations/README.md) |
| [`lib`](docs/lib/README.md) | Pure reusable helper functions, data types, calculations, and configuration presets exported across the repository. | 21 | [More →](docs/lib/README.md) |

</details>

<details>
<summary><h3>Hosts</h3></summary>

Master registry of target hosts declared via `host.<name>`. See [Hosts Documentation](docs/hosts/README.md).

| Host | Description | System | Docs |
| :--- | :--- | :--- | :--- |
| [`astrolabe`](docs/hosts/astrolabe.md) | Headless VPS Server (adje.app public edge and core services). | `x86_64-linux` | [More →](docs/hosts/astrolabe.md) |
| [`x240`](docs/hosts/x240.md) | ThinkPad Laptop Workstation (Desktop graphical workstation). | `x86_64-linux` | [More →](docs/hosts/x240.md) |

### Host Installation & Deployment

Target hosts in this configuration are partitioned declaratively with Disko, persisted through Impermanence, and configured via Nix flakes. Host-specific copy-paste commands are documented on each host's deep-dive page:
- [`astrolabe`](docs/hosts/astrolabe.md): Headless VPS Server (adje.app public edge and core services).
- [`x240`](docs/hosts/x240.md): ThinkPad Laptop Workstation (Desktop graphical workstation).

#### Prerequisites & Requirements

Before installing a host, verify:
1. **Architecture & Firmware**: 64-bit x86 target system booted in UEFI mode with network connectivity.
2. **Disko Partitioning**: The disk definition in the host configuration matches the physical disk device path (e.g. `/dev/sda` or `/dev/nvme0n1`).
3. **SOPS Age Private Key**: The host's age decryption key must be placed at `/persist/sops-nix/key.txt` with permissions `0400` so secrets decrypt on first boot.

### Track 1: Remote Automated Deployment via `nixos-anywhere`

For headless cloud instances or network-accessible hosts booted into a live environment:

```bash
# 1. Obtain and verify SSH root access to target IP
ssh root@<TARGET-IP>

# 2. Deploy system, format partitions via Disko, and copy SOPS secret key
nix run github:nix-community/nixos-anywhere -- \
  --flake .#<HOST> \
  --copy-secret /path/to/host-key.txt /persist/sops-nix/key.txt \
  root@<TARGET-IP>
```

### Track 2: Local Host Installation (NixOS Live ISO)

For bare-metal physical hosts booted from a standard NixOS Live ISO USB drive:

```bash
# 1. Elevate to root in the live environment
sudo -i

# 2. Clone repository to live memory
git clone https://github.com/LW-54/nixconf /tmp/nixconf
cd /tmp/nixconf

# 3. Format disk and mount partitions declaratively via Disko
nix --extra-experimental-features 'nix-command flakes' run github:nix-community/disko -- \
  --mode zap_create_mount \
  --flake .#<HOST>

# 4. Provision SOPS age secret key on mounted persistence volume
install -d -m 0700 /mnt/persist/sops-nix
install -m 0400 /path/to/host-key.txt /mnt/persist/sops-nix/key.txt

# 5. Install NixOS to target disk and reboot
nixos-install --flake .#<HOST> --no-root-passwd
reboot
```

### Track 3: Host Maintenance & System Rebuilds

```bash
# Rebuild and switch locally on the host
sudo nixos-rebuild switch --flake .#<HOST>

# Remote deployment over SSH from a management machine
nixos-rebuild switch --flake .#<HOST> --target-host root@<TARGET-IP>
```

</details>

<details>
<summary><h3>Contracts</h3></summary>

Pure contract interfaces defining shared option schemas decoupled from backends. Declared via `contract.<name>`. See [Contracts Documentation](docs/contracts/README.md).

| Contract | Description | Implementations | Docs |
| :--- | :--- | :--- | :--- |
| [`auth`](docs/contracts/auth.md) | Declarative single sign-on (SSO), forward authentication, access control policy, and LDAP directory contract. | [`authelia`](docs/implementations/authelia.md) | [More →](docs/contracts/auth.md) |
| [`backup`](docs/contracts/backup.md) | Declarative multi-provider backup contract separating per-provider schedules/retention, host vs shared repository scopes, per-service units, and boot-time most-recent auto-restore. | [`restic`](docs/implementations/restic.md) | [More →](docs/contracts/backup.md) |
| [`default-user`](docs/contracts/default-user.md) | Default primary user account identification, credentials, and configuration injection. | [`lw`](docs/implementations/lw.md) | [More →](docs/contracts/default-user.md) |
| [`home`](docs/contracts/home.md) | Declarative user home dotfile tree, XDG directory specifications, and session environment. | [`hjem`](docs/implementations/hjem.md) | [More →](docs/contracts/home.md) |
| [`monitoring`](docs/contracts/monitoring.md) | Declarative metrics, logs, blackbox probing, alerting rules, and dashboard provisioning contract. | [`alloy`](docs/implementations/alloy.md), [`grafana`](docs/implementations/grafana.md) | [More →](docs/contracts/monitoring.md) |
| [`persistence`](docs/contracts/persistence.md) | Declarative state preservation across ephemeral reboots for system and user directories. | [`impermanence`](docs/implementations/impermanence.md) | [More →](docs/contracts/persistence.md) |
| [`resources`](docs/contracts/resources.md) | Declarative compute tiering, cgroups v2 limits, OOM ordering, power-aware throttling, local disk volumes, and remote storage budgets. | [`cgroups`](docs/implementations/cgroups.md) | [More →](docs/contracts/resources.md) |
| [`reverse-proxy`](docs/contracts/reverse-proxy.md) | Declarative HTTP/TLS reverse proxy virtual host ingress and routing management. | [`caddy`](docs/implementations/caddy.md) | [More →](docs/contracts/reverse-proxy.md) |
| [`secrets`](docs/contracts/secrets.md) | Declarative encrypted secrets provisioning, filesystem mounting, and permission management. | [`sops`](docs/implementations/sops.md) | [More →](docs/contracts/secrets.md) |
| [`storage`](docs/contracts/storage.md) | Declarative multi-provider storage contract separating open driver definitions, logical providers, host/shared slices, and mount requests. | [`rclone`](docs/implementations/rclone.md) | [More →](docs/contracts/storage.md) |
| [`wayland`](docs/contracts/wayland.md) | Wayland compositor registration, session targets, and graphical environment management. | [`uwsm`](docs/implementations/uwsm.md) | [More →](docs/contracts/wayland.md) |

</details>

<details>
<summary><h3>Implementations</h3></summary>

Concrete capability providers satisfying contract interfaces with services and packages. Declared via `implementation.<name>`. See [Implementations Documentation](docs/implementations/README.md).

| Implementation | Description | Contract | Docs |
| :--- | :--- | :--- | :--- |
| [`alloy`](docs/implementations/alloy.md) | Telemetry collection agent implementation using Grafana Alloy for metrics scraping, log shipping, and blackbox probing. | [`monitoring`](docs/contracts/monitoring.md) | [More →](docs/implementations/alloy.md) |
| [`authelia`](docs/implementations/authelia.md) | Centralized SSO, forward authentication, 2FA, and LDAP directory implementation using Authelia and LLDAP. | [`auth`](docs/contracts/auth.md) | [More →](docs/implementations/authelia.md) |
| [`caddy`](docs/implementations/caddy.md) | Automated TLS virtual host reverse proxy implementation using Caddy. | [`reverse-proxy`](docs/contracts/reverse-proxy.md) | [More →](docs/implementations/caddy.md) |
| [`cgroups`](docs/implementations/cgroups.md) | Systemd control groups v2 tiering, OOM ordering, power policy, local disk volumes, and remote storage budget implementation. | [`resources`](docs/contracts/resources.md) | [More →](docs/implementations/cgroups.md) |
| [`grafana`](docs/implementations/grafana.md) | Full observability stack implementation using Grafana, VictoriaMetrics, VictoriaLogs, vmalert, Alertmanager, and Grafana Alloy. | [`monitoring`](docs/contracts/monitoring.md) | [More →](docs/implementations/grafana.md) |
| [`hjem`](docs/implementations/hjem.md) | Lightweight declarative home directory files and XDG environment manager. | [`home`](docs/contracts/home.md) | [More →](docs/implementations/hjem.md) |
| [`impermanence`](docs/implementations/impermanence.md) | Ephemeral root filesystem with persistent state bind-mounts via Impermanence. | [`persistence`](docs/contracts/persistence.md) | [More →](docs/implementations/impermanence.md) |
| [`lw`](docs/implementations/lw.md) | Primary human user account orchestration and identity provisioning. | [`default-user`](docs/contracts/default-user.md) | [More →](docs/implementations/lw.md) |
| [`rclone`](docs/implementations/rclone.md) | Declarative multi-provider storage mounts, crypt/union tiering, and rclone configuration provisioning. | [`storage`](docs/contracts/storage.md) | [More →](docs/implementations/rclone.md) |
| [`restic`](docs/implementations/restic.md) | Multi-provider restic backup implementation backed by rclone storage slices, per-provider schedules/retention, and boot-time most-recent auto-restore. | [`backup`](docs/contracts/backup.md) | [More →](docs/implementations/restic.md) |
| [`sops`](docs/implementations/sops.md) | Declarative encrypted secrets provisioning using SOPS and age keys. | [`secrets`](docs/contracts/secrets.md) | [More →](docs/implementations/sops.md) |
| [`uwsm`](docs/implementations/uwsm.md) | Universal Wayland Session Manager integration for desktop environments. | [`wayland`](docs/contracts/wayland.md) | [More →](docs/implementations/uwsm.md) |

</details>

<details>
<summary><h3>Features</h3></summary>

Reusable system configurations and desktop services consuming contracts. Declared via `feature.<name>`. See [Features Documentation](docs/features/README.md).

| Feature | Description | Docs |
| :--- | :--- | :--- |
| [`antigravity`](docs/features/antigravity.md) | Modular Google Antigravity CLI (agy), declarative config/rules, remote-control daemon, Rust hub, desktop/IDE packages, and Gemini API shell. | [More →](docs/features/antigravity.md) |
| [`attic`](docs/features/attic.md) | Self-hosted Attic Nix binary cache server with content-defined chunking deduplication, local storage, and automatic LRU garbage collection. | [More →](docs/features/attic.md) |
| [`audio`](docs/features/audio.md) | PipeWire sound server and real-time audio processing stack. | [More →](docs/features/audio.md) |
| [`bitwarden`](docs/features/bitwarden.md) | Bitwarden password manager CLI wrapper, desktop application, and vault retrieval helpers. | [More →](docs/features/bitwarden.md) |
| [`copyparty`](docs/features/copyparty.md) | Self-hosted multi-protocol file server, resumable upload hub, and cloud storage browser via Copyparty. | [More →](docs/features/copyparty.md) |
| [`cosmic`](docs/features/cosmic.md) | Next-generation COSMIC desktop environment and greeter. | [More →](docs/features/cosmic.md) |
| [`cursor`](docs/features/cursor.md) | XCursor theme configuration and icon assets. | [More →](docs/features/cursor.md) |
| [`direnv`](docs/features/direnv.md) | Per-directory declarative shell environment integration via nix-direnv. | [More →](docs/features/direnv.md) |
| [`disko`](docs/features/disko.md) | Declarative disk partitioning and filesystem layouts via Disko. | [More →](docs/features/disko.md) |
| [`docker`](docs/features/docker.md) | Docker application container engine, socket activation, and state persistence. | [More →](docs/features/docker.md) |
| [`dolphin`](docs/features/dolphin.md) | KDE Dolphin file manager with Wayland integration and isolated runtime plugins. | [More →](docs/features/dolphin.md) |
| [`fonts`](docs/features/fonts.md) | System typography and developer monospace font packages. | [More →](docs/features/fonts.md) |
| [`foot`](docs/features/foot.md) | Fast, lightweight Wayland terminal emulator with server-client architecture. | [More →](docs/features/foot.md) |
| [`git`](docs/features/git.md) | Git version control system, global/per-user configuration, and Bitwarden GitHub SSH/CLI shells. | [More →](docs/features/git.md) |
| [`greetd`](docs/features/greetd.md) | Lightweight console greeter and graphical session launcher via tuigreet. | [More →](docs/features/greetd.md) |
| [`helium`](docs/features/helium.md) | Helium web browser with custom runtime flags and enterprise policy management. | [More →](docs/features/helium.md) |
| [`labwc`](docs/features/labwc.md) | Labwc stacking Wayland compositor with window manager keybindings and XDG autostart. | [More →](docs/features/labwc.md) |
| [`locale`](docs/features/locale.md) | System internationalization, time zone, and language locale configuration. | [More →](docs/features/locale.md) |
| [`micro`](docs/features/micro.md) | Modern and intuitive terminal-based text editor with wrapped declarative configuration. | [More →](docs/features/micro.md) |
| [`nix`](docs/features/nix.md) | Nix package manager daemon settings, binary caches, garbage collection, and nix-ld. | [More →](docs/features/nix.md) |
| [`noctalia`](docs/features/noctalia.md) | Noctalia shell environment, status bar, app launcher, and wallpaper manager. | [More →](docs/features/noctalia.md) |
| [`ntfy`](docs/features/ntfy.md) | Self-hosted push notification server (ntfy) with declarative admin credentials, metrics, probes, and Alertmanager wiring. | [More →](docs/features/ntfy.md) |
| [`perf-monitor`](docs/features/perf-monitor.md) | Continuous Nixconf CI, Nix evaluation, binary cache latency, and cache-isolation monitoring exported to VictoriaMetrics and Grafana. | [More →](docs/features/perf-monitor.md) |
| [`rex`](docs/features/rex.md) | Rex persistent terminal multiplexer, login server with Tailscale Serve remote access, and CLI tooling. | [More →](docs/features/rex.md) |
| [`romm`](docs/features/romm.md) | Self-hosted retro game library manager, browser emulator (EmulatorJS), and cross-device save sync server via RomM. | [More →](docs/features/romm.md) |
| [`snapshot`](docs/features/snapshot.md) | Atomic local Btrfs read-only snapshots paired with deduplicated restic off-site host snapshots and manual CLI triggers. | [More →](docs/features/snapshot.md) |
| [`ssh`](docs/features/ssh.md) | OpenSSH server daemon hardening, authorized key distribution, and master SSH key agent shell. | [More →](docs/features/ssh.md) |
| [`tack`](docs/features/tack.md) | Flake input pinning and lockfile orchestration tool. | [More →](docs/features/tack.md) |
| [`tailscale`](docs/features/tailscale.md) | Tailscale WireGuard mesh VPN daemon, firewall rules, and persistent node identity. | [More →](docs/features/tailscale.md) |
| [`ttyd`](docs/features/ttyd.md) | Web terminal server bridging browser sessions to persistent tmux-backed system shells via ttyd. | [More →](docs/features/ttyd.md) |
| [`uchiyomi`](docs/features/uchiyomi.md) | Self-hosted manga, manhwa, and webtoon server, reader, and downloader stack. | [More →](docs/features/uchiyomi.md) |
| [`user`](docs/features/user.md) | Normal user account helper functions and querying utilities. | [More →](docs/features/user.md) |
| [`vaultwarden`](docs/features/vaultwarden.md) | Self-hosted Bitwarden compatible password manager server. | [More →](docs/features/vaultwarden.md) |
| [`vivaldi`](docs/features/vivaldi.md) | Vivaldi web browser with Widevine and proprietary media codecs. | [More →](docs/features/vivaldi.md) |
| [`vscode`](docs/features/vscode.md) | Visual Studio Code editor environment and persistence. | [More →](docs/features/vscode.md) |
| [`wifi-eduroam`](docs/features/wifi-eduroam.md) | Eduroam WPA2-Enterprise 802.1X wireless networking integration via NetworkManager. | [More →](docs/features/wifi-eduroam.md) |
| [`zed`](docs/features/zed.md) | Zed editor environment, declarative settings/keymaps, SSH remote presets, and wrapped CLI/LSP toolchain. | [More →](docs/features/zed.md) |

</details>

<details>
<summary><h3>Libraries</h3></summary>

Pure reusable helper functions, data types, calculations, and presets. Declared via `lib.<name>`. See [Library Documentation](docs/lib/README.md).

| Library Namespace | Description | Docs |
| :--- | :--- | :--- |
| [`attic`](docs/lib/attic.md) | Self-hosted Attic Nix binary cache server with content-defined chunking deduplication, local storage, and automatic LRU garbage collection. | [More →](docs/lib/attic.md) |
| [`auth`](docs/lib/auth.md) | Library helpers and constructors for the 'auth' contract. | [More →](docs/lib/auth.md) |
| [`backup`](docs/lib/backup.md) | Library helpers and constructors for the 'backup' contract. | [More →](docs/lib/backup.md) |
| [`bitwarden`](docs/lib/bitwarden.md) | Bitwarden password manager CLI wrapper, desktop application, and vault retrieval helpers. | [More →](docs/lib/bitwarden.md) |
| [`ci`](docs/lib/ci.md) | Continuous integration workflow helpers, YAML serialization, and derivation collection utilities. | [More →](docs/lib/ci.md) |
| [`default-user`](docs/lib/default-user.md) | Library helpers and constructors for the 'default-user' contract. | [More →](docs/lib/default-user.md) |
| [`disko`](docs/lib/disko.md) | Declarative disk partitioning and filesystem layouts via Disko. | [More →](docs/lib/disko.md) |
| [`docs`](docs/lib/docs.md) | Documentation generator turning the `docs` page registry, primitive metadata, and the architecture graph into markdown. | [More →](docs/lib/docs.md) |
| [`graph`](docs/lib/graph.md) | Canonical Semantic Code Property Graph (CPG) framework, algebraic calculus, and architectural projection functors. | [More →](docs/lib/graph.md) |
| [`home`](docs/lib/home.md) | Library helpers and constructors for the 'home' contract. | [More →](docs/lib/home.md) |
| [`lw`](docs/lib/lw.md) | Primary human user account orchestration and identity provisioning. | [More →](docs/lib/lw.md) |
| [`monitoring`](docs/lib/monitoring.md) | Library helpers and constructors for the 'monitoring' contract. | [More →](docs/lib/monitoring.md) |
| [`persistence`](docs/lib/persistence.md) | Library helpers and constructors for the 'persistence' contract. | [More →](docs/lib/persistence.md) |
| [`primitive`](docs/lib/primitive.md) | Primitives framework helper functions, option constructors, and utilities. | [More →](docs/lib/primitive.md) |
| [`resources`](docs/lib/resources.md) | Library helpers and constructors for the 'resources' contract. | [More →](docs/lib/resources.md) |
| [`reverse-proxy`](docs/lib/reverse-proxy.md) | Library helpers and constructors for the 'reverse-proxy' contract. | [More →](docs/lib/reverse-proxy.md) |
| [`secrets`](docs/lib/secrets.md) | Library helpers and constructors for the 'secrets' contract. | [More →](docs/lib/secrets.md) |
| [`sops`](docs/lib/sops.md) | Declarative encrypted secrets provisioning using SOPS and age keys. | [More →](docs/lib/sops.md) |
| [`storage`](docs/lib/storage.md) | Library helpers and constructors for the 'storage' contract. | [More →](docs/lib/storage.md) |
| [`user`](docs/lib/user.md) | Normal user account helper functions and querying utilities. | [More →](docs/lib/user.md) |
| [`wayland`](docs/lib/wayland.md) | Library helpers and constructors for the 'wayland' contract. | [More →](docs/lib/wayland.md) |

</details>

<details>
<summary><h3>Packages</h3></summary>

Executable packages exported across target platforms on `flake.packages`. See [Packages Documentation](docs/packages.md).

#### [`agent-git-bootstrap`](docs/packages.md#agent-git-bootstrap)
Zero-GUI CLI bootstrapper registering astrolabe's SOPS-encrypted GitHub deploy key and main branch ruleset.

```bash
nix run .#agent-git-bootstrap
```

```bash
nix run github:LW-54/nixconf#agent-git-bootstrap
```

#### [`agy`](docs/packages.md#agy)
Google Antigravity CLI - Describe what you need, and Antigravity handles the rest

```bash
nix run .#agy
```

```bash
nix run github:LW-54/nixconf#agy
```

#### [`agy-api`](docs/packages.md#agy-api)
Google Antigravity CLI - Describe what you need, and Antigravity handles the rest

```bash
nix run .#agy-api
```

```bash
nix run github:LW-54/nixconf#agy-api
```

#### [`antigravity`](docs/packages.md#antigravity)
Google Antigravity

```bash
nix run .#antigravity
```

```bash
nix run github:LW-54/nixconf#antigravity
```

#### [`antigravity-ide`](docs/packages.md#antigravity-ide)
Google Antigravity IDE

```bash
nix run .#antigravity-ide
```

```bash
nix run github:LW-54/nixconf#antigravity-ide
```

#### [`attic-bootstrap`](docs/packages.md#attic-bootstrap)
One-command Attic binary cache and GitHub Actions SOPS bootstrap helper.

```bash
nix run .#attic-bootstrap
```

```bash
nix run github:LW-54/nixconf#attic-bootstrap
```

#### [`bw`](docs/packages.md#bw)
Bitwarden CLI wrapper providing automated server configuration and session management.

```bash
nix run .#bw
```

```bash
nix run github:LW-54/nixconf#bw
```

#### [`ci`](docs/packages.md#ci)
GitHub Actions CI workflow synchronization and drift verification CLI

```bash
nix run .#ci
```

```bash
nix run github:LW-54/nixconf#ci
```

#### [`dolphin`](docs/packages.md#dolphin)
Dolphin file manager wrapper bundled with QtWayland plugins and breeze theme assets.

```bash
nix run .#dolphin
```

```bash
nix run github:LW-54/nixconf#dolphin
```

#### [`foot`](docs/packages.md#foot)
Application package foot.

```bash
nix run .#foot
```

```bash
nix run github:LW-54/nixconf#foot
```

#### [`git`](docs/packages.md#git)
Application package git.

```bash
nix run .#git
```

```bash
nix run github:LW-54/nixconf#git
```

#### [`menu`](docs/packages.md#menu)
Interactive fuzzy command palette and task runner dynamically derived from nixconf flake outputs.

```bash
nix run .#menu
```

```bash
nix run github:LW-54/nixconf#menu
```

#### [`micro`](docs/packages.md#micro)
Modern and intuitive terminal-based text editor

```bash
nix run .#micro
```

```bash
nix run github:LW-54/nixconf#micro
```

#### [`prof`](docs/packages.md#prof)
General-purpose Nix and command profiler with transparent nix PATH shim, SVG flamegraphs, Speedscope timelines, cache-diff, and CI telemetry.

```bash
nix run .#prof
```

```bash
nix run github:LW-54/nixconf#prof
```

#### [`storage`](docs/packages.md#storage)
Declarative multi-provider storage reconciler and drift checker across all fleet hosts.

```bash
nix run .#storage
```

```bash
nix run github:LW-54/nixconf#storage
```

#### [`test`](docs/packages.md#test)
Runs test tiers (eval, inspect, vm, install), multi-node scenarios, and interactive test VMs.

```bash
nix run .#test
```

```bash
nix run github:LW-54/nixconf#test
```

#### [`zed`](docs/packages.md#zed)
High-performance, multiplayer code editor from the creators of Atom and Tree-sitter

```bash
nix run .#zed
```

```bash
nix run github:LW-54/nixconf#zed
```

</details>

<details>
<summary><h3>DevShells</h3></summary>

Interactive development and administrative shells exported on `flake.devShells`. See [DevShells Documentation](docs/devshells.md).

#### [`default`](docs/devshells.md#default)
Main development shell with just, fzf, menu, nixprof, attic-client, and Nix linters.

```bash
nix develop .#default
```

```bash
nix develop github:LW-54/nixconf#default
```

#### [`gemini-api`](docs/devshells.md#gemini-api)
Development shell exporting SOPS-encrypted GEMINI_API_KEY with API-key-wrapped agy-api.

```bash
nix develop .#gemini-api
```

```bash
nix develop github:LW-54/nixconf#gemini-api
```

#### [`github-cli`](docs/devshells.md#github-cli)
Development shell configured with GitHub CLI (gh) and SOPS-encrypted GH_TOKEN.

```bash
nix develop .#github-cli
```

```bash
nix develop github:LW-54/nixconf#github-cli
```

#### [`github-ssh`](docs/devshells.md#github-ssh)
Development shell configured with Bitwarden-authenticated GitHub SSH deploy keys.

```bash
nix develop .#github-ssh
```

```bash
nix develop github:LW-54/nixconf#github-ssh
```

#### [`master-ssh`](docs/devshells.md#master-ssh)
Administrative development shell configured with Bitwarden-managed master SSH private keys.

```bash
nix develop .#master-ssh
```

```bash
nix develop github:LW-54/nixconf#master-ssh
```

#### [`sops-admin`](docs/devshells.md#sops-admin)
Administrative secret editing shell with Bitwarden-authenticated master SOPS age key.

```bash
nix develop .#sops-admin
```

```bash
nix develop github:LW-54/nixconf#sops-admin
```

#### [`sops-host`](docs/devshells.md#sops-host)
Host-level development shell configured to decrypt local host SOPS secrets.

```bash
nix develop .#sops-host
```

```bash
nix develop github:LW-54/nixconf#sops-host
```

#### [`storage-admin`](docs/devshells.md#storage-admin)
Administrative storage reconciliation shell unlocking SOPS_AGE_KEY via Bitwarden and exposing nixconf-storage.

```bash
nix develop .#storage-admin
```

```bash
nix develop github:LW-54/nixconf#storage-admin
```

</details>

<details>
<summary><h3>Engine & Tooling (<code>meta/</code>)</h3></summary>

The operational engine that inspects, documents, tests, and builds the repository infrastructure:

- [**Semantic Code Property Graph (`meta/graph`)**](docs/graph.md): Pure-Nix CPG merging syntax, dataflow, and derivations.
- [**Documentation Generator & Audit (`meta/docs`)**](docs/documentation.md): Type-checked markdown compiler maintaining 100% doc coverage ([Audit Dashboard](docs/coverage.md)).
- [**Testing Harness (`meta/tests`)**](docs/testing.md): Progressive 6-tier test driver (<code>eval</code>, <code>inspect</code>, <code>vm</code>, <code>install</code>, <code>interactive</code>, <code>run</code>).
- [**CI Compiler (`meta/ci`)**](docs/ci.md): Declarative GitHub Actions workflow compilation and drift checking.
- [**Developer Environment (`meta/devenv` &amp; `meta/menu`)**]: Lightweight pure-Nix devshell (`mkShellNoCC`) and fuzzy command palette (<code>menu</code>).

</details>

## Documentation

Comprehensive documentation is generated directly from Nix evaluation using the pure-Nix Labeled Property Graph (LPG) pipeline:

- **[Hosts Documentation](docs/hosts/README.md)**: Target host declarations, architecture specs, and hardware manifests.
- **[Contracts Documentation](docs/contracts/README.md)**: Pure contract interfaces, schema options, and custom types.
- **[Implementations Documentation](docs/implementations/README.md)**: Provider implementations satisfying contracts.
- **[Features Documentation](docs/features/README.md)**: Modular system services, applications, and desktop environments.
- **[Modules Documentation](docs/modules/README.md)**: Directory of all exported NixOS modules.
- **[Packages Documentation](docs/packages.md)**: Executable packages exported across platforms.
- **[DevShells Documentation](docs/devshells.md)**: Administrative and development shell environments.
- **[Library Documentation](docs/lib/README.md)**: Flake library functions, type signatures, and RFC 145 docstrings.
- **[Semantic Code Property Graph Architecture](docs/graph.md)**: Unified pure-Nix CPG merging AST, CFG, and PDG.
- **[Documentation Pipeline Reference](docs/documentation.md)**: Pure-Nix LPG graph IR and documentation generator guide.
- **[Testing Architecture & Verification Tiers](docs/testing.md)**: Multi-tier automated test harness from evaluation checks to QEMU VMs.
- **[Continuous Integration & Automation](docs/ci.md)**: Declarative GitHub Actions workflows, Cachix caching, and drift verification.

To re-generate or verify documentation integrity, use the `docs` CLI package:

```bash
nix run .#docs -- --write
nix run .#docs -- --check
```

## License

This project is licensed under the [MIT License](LICENSE).
