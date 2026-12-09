{
  inputs,
  self,
  ...
}: {
  feature.rex = {
    description = "Rex persistent terminal multiplexer, login server with Tailscale Serve remote access, and CLI tooling.";
    modules = {
      rex = {
        config,
        lib,
        options,
        pkgs,
        ...
      }: let
        cfg = config.rex;
        tailscaleExe = lib.getExe config.services.tailscale.package;
        tailscaledSocketFlag =
          lib.optionalString (config.services.rex.tailscaledSocket != null)
          "--socket=${lib.escapeShellArg (toString config.services.rex.tailscaledSocket)} ";
        serveStartScript = pkgs.writeShellScript "rex-tailscale-serve-start" ''
          set -euo pipefail
          ${tailscaleExe} ${tailscaledSocketFlag}wait
          exec ${tailscaleExe} ${tailscaledSocketFlag}serve --bg --https=${toString cfg.tailscaleServe.httpsPort} unix:${lib.escapeShellArg config.services.rex.loginServer.tailscaleServe.socketPath}
        '';
      in {
        imports = [
          inputs.rex.nixosModules.default
        ];

        options.rex =
          {
            enable = lib.mkEnableOption "Rex terminal multiplexer and login server" // {default = true;};

            package = lib.mkOption {
              type = lib.types.package;
              default = inputs.rex.packages.${pkgs.stdenv.hostPlatform.system}.rex;
              defaultText = lib.literalExpression "inputs.rex.packages.\${pkgs.stdenv.hostPlatform.system}.rex";
              description = "Rex package providing the CLI, server, terminfo, and SSH guard.";
            };

            user = lib.mkOption {
              type = lib.types.nullOr lib.types.str;
              default = null;
              apply = user:
                if user != null
                then user
                else if (config.default-user.enable or false)
                then config.default-user.username
                else let
                  normalNames = self.lib.user.normalUserNames config;
                in
                  if normalNames != []
                  then builtins.head normalNames
                  else "root";
              description = "Target operating system account mapped by the Rex login server.";
            };

            principals = lib.mkOption {
              type = lib.types.nullOr (lib.types.listOf lib.types.str);
              default = null;
              apply = principals:
                if principals != null
                then principals
                else if (config.default-user.enable or false) && (config.default-user.email or "") != ""
                then ["tailscale:${config.default-user.email}"]
                else ["tailscale:*"];
              description = "Tailscale principal keys allowed to log into `rex.user` through the Rex login server.";
            };

            tailscaleServe = {
              enable = lib.mkOption {
                type = lib.types.bool;
                default = true;
                description = "Expose the Rex login server over tailnet HTTPS via the host's Tailscale Serve.";
              };

              httpsPort = lib.mkOption {
                type = lib.types.port;
                default = 7297;
                description = "Tailscale Serve HTTPS port for the Rex login server (Rex clients probe both 443 and 7297 automatically).";
              };
            };

            socketActivation = lib.mkOption {
              type = lib.types.bool;
              default = false;
              description = "Whether systemd holds the login server sockets and starts `rex-login-server.service` on demand.";
            };
          }
          // self.lib.monitoring.mkOption {
            units = ["rex-login-server.service"];
          }
          // self.lib.resources.mkOption {
            tier = "standard";
            memory = {
              high = "256M";
              max = "512M";
            };
          };

        config = lib.mkIf cfg.enable (lib.mkMerge [
          {
            services.rex = {
              package = cfg.package;
              installClient = true;
              loginServer = {
                enable = true;
                socketActivation = cfg.socketActivation;
                tailscaleServe = {
                  inherit (cfg.tailscaleServe) enable httpsPort;
                };
                accounts.${cfg.user}.principals = cfg.principals;
                defaults = lib.genAttrs cfg.principals (_: cfg.user);
              };
            };

            # Keep per-user Rex servers and terminal sessions alive when no interactive TTY session is attached.
            users.users.${cfg.user}.linger = lib.mkIf (cfg.user != "root") true;

            # NixOS resets PATH in interactive shells; preserve REX_BIN_DIR at the front inside Rex terminals.
            environment.interactiveShellInit = ''
              if [ -n "''${REX_BIN_DIR:-}" ]; then
                case ":$PATH:" in
                  *":$REX_BIN_DIR:"*) ;;
                  *) export PATH="$REX_BIN_DIR:$PATH" ;;
                esac
              fi
            '';

            # Avoid blocking `multi-user.target` or initial `nixos-rebuild switch` on `tailscale wait`
            # when offline or before first Tailscale login; Serve activates as soon as tailscaled connects.
            systemd.services.rex-tailscale-serve = lib.mkIf cfg.tailscaleServe.enable {
              wantedBy = lib.mkIf (config.testing.enable or false) (lib.mkForce []);
              serviceConfig = {
                Type = lib.mkForce "simple";
                ExecStartPre = lib.mkForce [];
                ExecStart = lib.mkForce "${serveStartScript}";
              };
            };

            persistence.users = lib.mkIf ((config.persistence.enable or false) && cfg.user != "root") {
              ${cfg.user}.data.directories = [
                ".local/state/rex"
                ".config/rex"
              ];
            };
          }
          (lib.mkIf (options ? testing) {
            testing.rex = {
              description = "Rex login server, PAM service, accounts policy, user lingering, and Tailscale Serve integration";

              evalChecks = {
                tailscale-enabled = {
                  assertion = !cfg.tailscaleServe.enable || config.services.tailscale.enable;
                  message = "`rex.tailscaleServe.enable` requires `services.tailscale.enable = true` (import `self.nixosModules.tailscale`).";
                };

                user-linger-enabled = {
                  assertion = cfg.user == "root" || (config.users.users.${cfg.user}.linger or false);
                  message = "User `${cfg.user}` must have `linger = true` so Rex personal sessions survive disconnects.";
                };

                persisted-user-state = {
                  assertion =
                    !((config.persistence.enable or false) && cfg.user != "root")
                    || builtins.elem ".local/state/rex" config.persistence.users.${cfg.user}.data.directories;
                  message = "`.local/state/rex` must be persisted for `${cfg.user}` when impermanence is enabled.";
                };
              };

              inspectChecks.rex-login-server = {
                description = "Verify Rex login server unit, PAM config, accounts policy, and Tailscale Serve unit";
                script = ''
                  ${self.lib.testing.mkInspectFile {
                    path = "$etc/rex/accounts.jsonc";
                    pattern = builtins.head cfg.principals;
                  }}
                  if [ ! -e "$etc/pam.d/rex-login-server" ]; then
                    echo "Error: /etc/pam.d/rex-login-server was not generated!" >&2
                    exit 1
                  fi
                  if [ ! -e "$etc/systemd/system/rex-login-server.service" ]; then
                    echo "Error: rex-login-server.service was not generated!" >&2
                    exit 1
                  fi
                  ${lib.optionalString cfg.tailscaleServe.enable ''
                    ${self.lib.testing.mkInspectFile {
                      path = "$etc/systemd/system/rex-tailscale-serve.service";
                      pattern = "Type=simple";
                    }}
                  ''}
                '';
              };

              vmChecks.rex-login-server = {
                description = "rex-login-server starts cleanly, creates its Unix sockets, and installs the rex CLI";
                script = ''
                  machine.wait_for_unit("rex-login-server.service")
                  machine.succeed("test -S /run/rex/login-server.sock")
                  ${lib.optionalString cfg.tailscaleServe.enable ''
                    machine.succeed("test -S ${config.services.rex.loginServer.tailscaleServe.socketPath}")
                  ''}
                  machine.succeed("${lib.getExe cfg.package} --help >/dev/null")
                '';
              };
            };
          })
          (self.lib.monitoring.mkConfig {
            inherit config cfg;
            name = "rex";
          })
          (self.lib.resources.mkConfig {inherit config cfg;})
        ]);
      };
    };
  };

  docs.sections."features/rex".usage = {
    order = 80;
    content = ''
      ## Remote Access Setup (iPhone, Windows, CLI)

      1. **Enroll the host on Tailscale** (one-time per machine; persisted in `/var/lib/tailscale`):
         ```bash
         sudo tailscale up
         ```
      2. **Enable MagicDNS and HTTPS Certificates** in the Tailscale Admin Console (*DNS* tab) so Tailscale Serve can issue TLS certificates for `<host>.<tailnet>.ts.net`.
      3. **Verify Serve is active**:
         ```bash
         systemctl status rex-login-server rex-tailscale-serve
         tailscale serve status
         ```
      4. **Connect from clients** signed into the same Tailscale account (`<host>.<tailnet>.ts.net`):
         - **iPhone (Rex iOS app)**: Add remote host `<host>.<tailnet>.ts.net` (HTTPS port `7297` is discovered automatically).
         - **Windows / CLI**: `rex --server <host>.<tailnet>.ts.net ls` or add `<host>.<tailnet>.ts.net` in the client.
    '';
  };
}
