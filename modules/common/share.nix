{ pkgs, ... }:

{
  fileSystems."/mnt/share" = {
    device = "share@100.106.188.117:/mnt/share";
    fsType = "sshfs";
    options = [
      "nodev"
      "noatime"
      "allow_other"
      "IdentityFile=/root/.ssh/share"
    ];
  };
}
