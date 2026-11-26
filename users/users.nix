{
  config,
  lib,
  pkgs,
  ...
}:
{
  users.users."${config.my.user.name}" = {
    isNormalUser = lib.mkForce true;
    isSystemUser = lib.mkForce false;
    home = lib.mkForce "/home/${config.my.user.name}";
    shell = pkgs.fish;
    extraGroups = [
      "wheel"
      "video"
      "input"
    ];
  };

  # Applies to every process running as this user, not just the harness.
  security.sudo.extraRules = [
    {
      users = [ config.my.user.name ];
      commands = [
        {
          command = "ALL";
          options = [ "NOPASSWD" ];
        }
      ];
    }
  ];
}
