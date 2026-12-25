{self, ...}: {
  feature.romm = {
    description = "Self-hosted retro game library manager, browser emulator (EmulatorJS), and cross-device save sync server via RomM.";
    modules = {
      romm = {
        config,
        lib,
        pkgs,
        ...
      }: let
        cfg = config.services.romm-server;
        isTest = config.testing.enable or false;

        networkName = "romm_app";
        dbHost = "romm-db";
        containers = ["romm" dbHost];

        backend = config.virtualisation.oci-containers.backend;
        backendPkg =
          if backend == "docker"
          then config.virtualisation.docker.package
          else config.virtualisation.podman.package;

        domain = config.reverse-proxy.domain or null;
        fqdn =
          if cfg.subdomain != null && domain != null
          then "${cfg.subdomain}.${domain}"
          else null;

        baseUrl =
          if fqdn != null
          then "https://${fqdn}"
          else "http://${cfg.address}:${toString cfg.port}";

        cgroupParentOpts = lib.optionals ((config.resources.enable or false) && cfg.resources.enable) [
          "--cgroup-parent=${self.lib.resources.sliceName cfg.resources.tier}"
        ];

        dbReadyScript = pkgs.writeShellScript "romm-db-wait-ready" ''
          set -euo pipefail
          for _ in $(${pkgs.coreutils}/bin/seq 1 60); do
            if ${backendPkg}/bin/${backend} exec ${dbHost} healthcheck.sh --connect --innodb_initialized >/dev/null 2>&1; then
              exit 0
            fi
            ${pkgs.coreutils}/bin/sleep 1
          done
          echo "Timed out waiting for ${dbHost} InnoDB initialization; continuing." >&2
          exit 0
        '';
      in {
        options.services.romm-server =
          {
            enable = lib.mkEnableOption "RomM retro game library manager stack" // {default = true;};

            image = lib.mkOption {
              type = lib.types.str;
              default = "ghcr.io/rommapp/romm:latest";
              description = "OCI image for the RomM application server.";
            };

            dbImage = lib.mkOption {
              type = lib.types.str;
              default = "docker.io/library/mariadb:11";
              description = "OCI image for the companion MariaDB database server.";
            };

            dataDir = lib.mkOption {
              type = lib.types.str;
              default = "/var/lib/romm";
              description = "Base host state directory for RomM database, saves/assets, metadata resources, config, and Redis cache.";
            };

            libraryPath = lib.mkOption {
              type = lib.types.str;
              default =
                if cfg.storage.enable && cfg.storage.mountPoint != null
                then "${cfg.storage.mountPoint}/library"
                else "${cfg.dataDir}/library";
              description = "Host directory containing the ROM and BIOS library (mounted at `/romm/library`).";
            };

            assetsPath = lib.mkOption {
              type = lib.types.str;
              default = "${cfg.dataDir}/assets";
              description = "Host directory storing per-user saves, save states, screenshots, and uploads (kept local and backed up).";
            };

            resourcesPath = lib.mkOption {
              type = lib.types.str;
              default = "${cfg.dataDir}/resources";
              description = "Host directory storing scraped cover art and metadata resources.";
            };

            configPath = lib.mkOption {
              type = lib.types.str;
              default = "${cfg.dataDir}/config";
              description = "Host directory storing RomM `config.yml` overrides (e.g., EmulatorJS default cores).";
            };

            redisDataPath = lib.mkOption {
              type = lib.types.str;
              default = "${cfg.dataDir}/redis";
              description = "Host directory storing RomM embedded Valkey/Redis queue state.";
            };

            dbDataPath = lib.mkOption {
              type = lib.types.str;
              default = "${cfg.dataDir}/mariadb";
              description = "Host directory storing MariaDB InnoDB data files.";
            };

            inviteTokenExpirySeconds = lib.mkOption {
              type = lib.types.ints.positive;
              default = 86400;
              description = "Lifetime in seconds for single-use admin-generated user invitation links (default: 24 hours).";
            };

            scanWorkers = lib.mkOption {
              type = lib.types.ints.positive;
              default = 2;
              description = "Number of parallel worker processes used during library scans (kept low for rclone/FUSE stability).";
            };

            scheduledRescanCron = lib.mkOption {
              type = lib.types.str;
              default = "0 4 * * *";
              description = "Cron schedule for periodic background library rescans.";
            };

            sevenZipTimeout = lib.mkOption {
              type = lib.types.ints.positive;
              default = 180;
              description = "Timeout in seconds when inspecting compressed ROM archives over network storage.";
            };

            environment = lib.mkOption {
              type = lib.types.attrsOf lib.types.str;
              default = {};
              description = "Additional environment variables injected into the RomM container.";
            };
          }
          // self.lib.reverse-proxy.mkOption {
            subdomain = "romm";
            forwardAuth = false;
          }
          // self.lib.persistence.mkOption {
            directories = ["/var/lib/romm"];
          }
          // self.lib.backup.mkOption {
            paths = [
              "/var/lib/romm/assets"
              "/var/lib/romm/config"
              "/var/lib/romm/mariadb"
            ];
            beforeUnits = [
              "${backend}-romm.service"
              "${backend}-${dbHost}.service"
            ];
          }
          // self.lib.storage.mkOption {
            enable = true;
            slice = "romm";
            mountPoint = "/mnt/storage/romm";
            vfsCacheMode = "writes";
            uid = 1000;
            gid = 1000;
            umask = "002";
          }
          // self.lib.monitoring.mkOption {
            units = map (c: "${backend}-${c}.service") containers;
          }
          // self.lib.resources.mkOption {
            tier = "standard";
          };

        config = lib.mkIf cfg.enable (lib.mkMerge [
          {
            secrets.files = {
              romm-auth-secret-key = {
                store = "services/romm";
                key = "authSecretKey";
                testValue = "0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef";
              };
              romm-db-password = {
                store = "services/romm";
                key = "dbPassword";
                testValue = "nixconf-test-romm-db-password";
              };
              romm-db-root-password = {
                store = "services/romm";
                key = "dbRootPassword";
                testValue = "nixconf-test-romm-db-root-password";
              };
              romm-metadata-env = {
                store = "services/romm";
                key = "metadataEnv";
                testValue = "# optional metadata provider env vars";
              };
            };

            secrets.templates = {
              "romm-env" = {
                mode = "0400";
                content = ''
                  DB_PASSWD=${config.secrets.placeholder.romm-db-password}
                  ROMM_AUTH_SECRET_KEY=${config.secrets.placeholder.romm-auth-secret-key}
                '';
              };
              "romm-db-env" = {
                mode = "0400";
                content = ''
                  MARIADB_ROOT_PASSWORD=${config.secrets.placeholder.romm-db-root-password}
                  MARIADB_PASSWORD=${config.secrets.placeholder.romm-db-password}
                '';
              };
            };

            testing.vm.allowedFailedUnits =
              [
                "${backend}-*.service"
              ]
              ++ lib.optional cfg.storage.enable "romm-storage-prep.service";

            virtualisation.oci-containers.containers = let
              autoStart = !isTest;
            in {
              ${dbHost} = {
                inherit autoStart;
                image = cfg.dbImage;
                networks = [networkName];
                environment = {
                  TZ = config.time.timeZone or "UTC";
                  MARIADB_DATABASE = "romm";
                  MARIADB_USER = "romm-user";
                };
                environmentFiles = [
                  config.secrets.templates."romm-db-env".path
                ];
                volumes = [
                  "${cfg.dbDataPath}:/var/lib/mysql"
                ];
                extraOptions =
                  [
                    "--memory=1g"
                    "--memory-swap=1536m"
                    "--stop-timeout=30"
                  ]
                  ++ cgroupParentOpts;
              };

              romm = {
                inherit autoStart;
                inherit (cfg) image;
                ports = [
                  "${cfg.address}:${toString cfg.port}:8080"
                ];
                networks = [networkName];
                dependsOn = [dbHost];
                environment =
                  {
                    TZ = config.time.timeZone or "UTC";
                    ROMM_DB_DRIVER = "mariadb";
                    DB_HOST = dbHost;
                    DB_NAME = "romm";
                    DB_USER = "romm-user";
                    ROMM_BASE_URL = baseUrl;
                    DISABLE_AUTH = "false";
                    INVITE_TOKEN_EXPIRY_SECONDS = toString cfg.inviteTokenExpirySeconds;
                    HASHEOUS_API_ENABLED = "true";
                    ENABLE_RESCAN_ON_FILESYSTEM_CHANGE =
                      if cfg.storage.enable
                      then "false"
                      else "true";
                    ENABLE_SCHEDULED_RESCAN = "true";
                    SCHEDULED_RESCAN_CRON = cfg.scheduledRescanCron;
                    SCAN_WORKERS = toString cfg.scanWorkers;
                    SEVEN_ZIP_TIMEOUT = toString cfg.sevenZipTimeout;
                  }
                  // cfg.environment;
                environmentFiles = [
                  config.secrets.templates."romm-env".path
                  config.secrets.files.romm-metadata-env.path
                ];
                volumes = [
                  "${cfg.libraryPath}:/romm/library"
                  "${cfg.assetsPath}:/romm/assets"
                  "${cfg.resourcesPath}:/romm/resources"
                  "${cfg.configPath}:/romm/config"
                  "${cfg.redisDataPath}:/redis-data"
                ];
                extraOptions =
                  [
                    "--memory=2g"
                    "--memory-swap=2560m"
                    "--stop-timeout=40"
                  ]
                  ++ cgroupParentOpts;
              };
            };

            systemd.tmpfiles.rules =
              [
                "d ${cfg.dataDir} 0755 root root -"
                "d ${cfg.assetsPath} 0775 1000 1000 -"
                "d ${cfg.resourcesPath} 0775 1000 1000 -"
                "d ${cfg.configPath} 0775 1000 1000 -"
                "d ${cfg.redisDataPath} 0775 1000 1000 -"
                "d ${cfg.dbDataPath} 0755 root root -"
              ]
              ++ lib.optional cfg.storage.enable "d ${cfg.storage.mountPoint} 0755 root root -"
              ++ lib.optionals (!cfg.storage.enable) [
                "d ${cfg.libraryPath} 0775 1000 1000 -"
                "d ${cfg.libraryPath}/roms 0775 1000 1000 -"
                "d ${cfg.libraryPath}/bios 0775 1000 1000 -"
              ];

            systemd.services =
              {
                "oci-network-${networkName}" = {
                  description = "OCI Network ${networkName}";
                  after = ["network.target"];
                  wantedBy = ["multi-user.target"];
                  serviceConfig = {
                    Type = "oneshot";
                    RemainAfterExit = true;
                  };
                  script = ''
                    ${backendPkg}/bin/${backend} network inspect ${networkName} >/dev/null 2>&1 || \
                      ${backendPkg}/bin/${backend} network create ${networkName}
                  '';
                };
              }
              // lib.optionalAttrs cfg.storage.enable {
                romm-storage-prep = {
                  description = "Ensure RomM remote storage directories exist";
                  after = ["rclone-config.service" "network-online.target"];
                  wants = ["network-online.target"];
                  requires = ["rclone-config.service"];
                  wantedBy = lib.optionals (!isTest) ["multi-user.target"];
                  path = [pkgs.coreutils pkgs.rclone];
                  serviceConfig = {
                    Type = "oneshot";
                    RemainAfterExit = true;
                  };
                  script = ''
                    slice=${lib.escapeShellArg cfg.storage.slice}
                    lib_path=${lib.escapeShellArg cfg.libraryPath}

                    timeout --kill-after=5s 20s rclone --config /run/rclone/rclone.conf \
                      --contimeout=5s --timeout=15s --retries=1 --low-level-retries=1 \
                      mkdir "$slice:library/roms"
                    timeout --kill-after=5s 20s rclone --config /run/rclone/rclone.conf \
                      --contimeout=5s --timeout=15s --retries=1 --low-level-retries=1 \
                      mkdir "$slice:library/bios"

                    install -d -m 0775 "$lib_path/roms" "$lib_path/bios"
                  '';
                };
              }
              // lib.genAttrs (map (c: "${backend}-${c}") containers) (c:
                {
                  after =
                    ["oci-network-${networkName}.service" "sops-install-secrets.service"]
                    ++ lib.optional (c == "${backend}-romm" && cfg.storage.enable) "romm-storage-prep.service";
                  wants = ["sops-install-secrets.service"];
                  requires =
                    ["oci-network-${networkName}.service"]
                    ++ lib.optional (c == "${backend}-romm" && cfg.storage.enable) "romm-storage-prep.service";
                }
                // lib.optionalAttrs (c == "${backend}-${dbHost}" && !isTest) {
                  serviceConfig.ExecStartPost = ["${dbReadyScript}"];
                }
                // lib.optionalAttrs (c == "${backend}-romm" && cfg.storage.enable) {
                  unitConfig.RequiresMountsFor = [cfg.storage.mountPoint];
                });

            testing.romm = {
              description = "RomM retro game manager OCI stack, Caddy isolation headers, and security invariants";

              evalChecks = {
                built-in-auth-no-forward-auth = {
                  assertion = !cfg.forwardAuth;
                  message = "`services.romm-server.forwardAuth` must stay false so RomM's invite links and client API tokens work without proxy interference.";
                };

                auth-not-disabled = {
                  assertion = (config.virtualisation.oci-containers.containers.romm.environment.DISABLE_AUTH or "false") == "false";
                  message = "RomM must never run with `DISABLE_AUTH=true` on a shared server.";
                };

                watcher-disabled-on-rclone = {
                  assertion =
                    !cfg.storage.enable
                    || (config.virtualisation.oci-containers.containers.romm.environment.ENABLE_RESCAN_ON_FILESYSTEM_CHANGE or "false") == "false";
                  message = "RomM filesystem watcher must be disabled when `/romm/library` is backed by an rclone FUSE mount.";
                };
              };

              inspectChecks = {
                units = {
                  description = "Verify RomM and MariaDB OCI container systemd units exist and wire required env vars";
                  script = ''
                    ${self.lib.testing.mkInspectFile {
                      path = "$etc/systemd/system/${backend}-romm.service";
                      pattern = "${backend}-romm-start";
                    }}
                    ${self.lib.testing.mkInspectFile {
                      path = "$etc/systemd/system/${backend}-${dbHost}.service";
                      pattern = "${backend}-${dbHost}-start";
                    }}
                    romm_start="$(sed -n 's/^ExecStart=\([^ ]*\).*/\1/p' "$etc/systemd/system/${backend}-romm.service")"
                    db_start="$(sed -n 's/^ExecStart=\([^ ]*\).*/\1/p' "$etc/systemd/system/${backend}-${dbHost}.service")"
                    grep -Fq "ROMM_BASE_URL" "$romm_start"
                    grep -Fq "MARIADB_DATABASE" "$db_start"
                  '';
                };

                caddy-headers = {
                  description = "Verify Caddy virtual host sets noindex and Cross-Origin Isolation headers for EmulatorJS";
                  script = lib.optionalString ((config.reverse-proxy.enable or false) && fqdn != null) ''
                    ${self.lib.testing.mkInspectFile {
                      path = "$etc/caddy/caddy_config";
                      pattern = "Cross-Origin-Opener-Policy";
                    }}
                    ${self.lib.testing.mkInspectFile {
                      path = "$etc/caddy/caddy_config";
                      pattern = "X-Robots-Tag";
                    }}
                  '';
                };
              };
            };
          }
          (lib.mkIf ((config.reverse-proxy.enable or false) && fqdn != null) {
            reverse-proxy.hosts.${fqdn}.extraConfig = ''
              header {
                X-Robots-Tag "noindex, nofollow"
                Cross-Origin-Opener-Policy "same-origin"
                Cross-Origin-Embedder-Policy "require-corp"
              }
            '';
          })
          (lib.mkIf ((config.persistence.enable or false) && backend == "podman") {
            persistence.directories = ["/var/lib/containers"];
          })
          (self.lib.reverse-proxy.mkConfig {inherit config cfg;})
          (self.lib.persistence.mkConfig {inherit config cfg;})
          (self.lib.backup.mkConfig {inherit config cfg;})
          (self.lib.storage.mkConfig {inherit config cfg;})
          (self.lib.monitoring.mkConfig {
            inherit config cfg;
            name = "romm";
          })
          (self.lib.resources.mkConfig {inherit config cfg;})
          (lib.mkIf (config.monitoring.enable or false) {
            monitoring.exporters.cadvisor.enable = true;
          })
        ]);
      };
    };
  };
}
