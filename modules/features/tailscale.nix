{self, ...}: {
  feature.tailscale = {
    description = "Tailscale WireGuard mesh VPN daemon, firewall rules, and persistent node identity.";
    modules = {
      tailscale = {
        config,
        lib,
        options,
        ...
      }: let
        cfg = config.tailscale;
        tsCfg = config.services.tailscale;
      in {
        options.tailscale =
          {
            enable = lib.mkEnableOption "Tailscale mesh VPN daemon" // {default = true;};

            openFirewall = lib.mkOption {
              type = lib.types.bool;
              default = true;
              description = "Whether to open the Tailscale WireGuard UDP port in the host firewall.";
            };

            trustInterface = lib.mkOption {
              type = lib.types.bool;
              default = true;
              description = "Whether to trust the Tailscale network interface in the host firewall so tailnet clients can reach local services (e.g. SSH).";
            };

            useRoutingFeatures = lib.mkOption {
              type = lib.types.enum ["none" "client" "server" "both"];
              default = "client";
              description = "Tailscale routing features to enable (sets reverse-path filtering and IP forwarding accordingly).";
            };

            extraSetFlags = lib.mkOption {
              type = lib.types.listOf lib.types.str;
              default = [];
              description = "Additional flags passed to `tailscale set` via `services.tailscale.extraSetFlags`.";
            };
          }
          // self.lib.monitoring.mkOption {
            units = ["tailscaled.service"];
          }
          // self.lib.resources.mkOption {
            tier = "critical";
            memory = {
              min = "16M";
              low = "32M";
              high = "256M";
              max = "512M";
            };
          };

        config = lib.mkIf cfg.enable (lib.mkMerge [
          {
            services.tailscale = {
              enable = true;
              inherit (cfg) openFirewall useRoutingFeatures extraSetFlags;
            };

            networking.firewall.trustedInterfaces = lib.mkIf cfg.trustInterface [tsCfg.interfaceName];

            persistence.directories = lib.mkIf (config.persistence.enable or false) [
              "/var/lib/tailscale"
            ];
          }
          (lib.mkIf (options ? testing) {
            testing.tailscale = {
              description = "Tailscale daemon, firewall rules, and persistent state directory";

              evalChecks = {
                firewall-udp-port = {
                  assertion =
                    !(cfg.openFirewall && config.networking.firewall.enable)
                    || builtins.elem tsCfg.port config.networking.firewall.allowedUDPPorts;
                  message = "Tailscale UDP port ${toString tsCfg.port} must be allowed in `networking.firewall.allowedUDPPorts`.";
                };

                trusted-interface = {
                  assertion =
                    !(cfg.trustInterface && config.networking.firewall.enable)
                    || builtins.elem tsCfg.interfaceName config.networking.firewall.trustedInterfaces;
                  message = "Tailscale interface `${tsCfg.interfaceName}` must be listed in `networking.firewall.trustedInterfaces`.";
                };

                persisted-state = {
                  assertion =
                    !(config.persistence.enable or false)
                    || builtins.elem "/var/lib/tailscale" config.persistence.directories;
                  message = "`/var/lib/tailscale` must be persisted when impermanence is enabled.";
                };
              };

              inspectChecks.tailscaled-unit = {
                description = "tailscaled.service unit is generated in /etc/systemd/system";
                script = ''
                  if [ ! -e "$etc/systemd/system/tailscaled.service" ]; then
                    echo "Error: tailscaled.service was not generated!" >&2
                    exit 1
                  fi
                '';
              };

              vmChecks.tailscaled-running = {
                description = "tailscaled.service starts cleanly";
                script = ''
                  machine.wait_for_unit("tailscaled.service")
                '';
              };
            };
          })
          (self.lib.monitoring.mkConfig {
            inherit config cfg;
            name = "tailscale";
          })
          (self.lib.resources.mkConfig {inherit config cfg;})
        ]);
      };
    };
  };
}
