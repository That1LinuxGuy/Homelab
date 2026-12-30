{ pkgs, ... }:

{
  environment.systemPackages = [
    pkgs.rclone
  ];

  services.tailscale.enable = true;

  environment.etc."rclone-share.conf".text = ''
    [share]
    type = sftp
    host = 100.106.188.117
    port = 22
    user = share
    key_file = /root/.ssh/share
    host_key_algorithms = ssh-ed25519
    known_hosts_file = /root/.ssh/known_hosts
    shell_type = none
  '';

  fileSystems."/mnt/share" = {
    device = "share:/mnt/share";
    fsType = "rclone";

    options = [
      "rw"
      "nodev"
      "nosuid"
      "nofail"
      "_netdev"
      "allow_other"
      "args2env"

      "x-systemd.automount"
      "x-systemd.mount-timeout=15s"

      "cache_dir=/var/cache/rclone/share"
      "config=/etc/rclone-share.conf"

      "vfs_cache_mode=full"
      "vfs_cache_max_size=20G"
      "vfs_cache_max_age=72h"
      "vfs_write_back=5s"

      "dir_cache_time=15s"
      "poll_interval=0"

      "contimeout=10s"
      "timeout=60s"
    ];
  };
}
