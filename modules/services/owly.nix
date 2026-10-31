{ inputs, ... }:
{
  imports = [ inputs.owly.nixosModules.default ];

  services.owly = {
    enable = true;
    settings = {
      allow_untested = true;
    };
  };
}
