{
  flake.modules.nixos."nixosConfigurations/home03" =
    {
      config,
      lib,
      pkgs,
      modulesPath,
      ...
    }:
    {
      imports = [
        (modulesPath + "/installer/scan/not-detected.nix")
      ];

      boot.initrd.availableKernelModules = [
        "xhci_pci"
        "ahci"
        "usbhid"
        "usb_storage"
        "sd_mod"
        "sr_mod"
        "rtsx_usb_sdmmc"
      ];
      boot.extraModulePackages = [ ];
      boot.initrd.kernelModules = [ ];
      boot.kernelModules = [ "kvm-intel" ];

      fileSystems."/" = {
        device = "/dev/disk/by-uuid/a008a050-1a9e-4f34-beab-e9aefb70c5f3";
        fsType = "ext4";
      };

      fileSystems."/boot" = {
        device = "/dev/disk/by-uuid/6611-73C9";
        fsType = "vfat";
        options = [
          "dmask=0077"
          "fmask=0077"
        ];
      };

      swapDevices = [
        { device = "/dev/disk/by-uuid/feb60483-b595-4f1c-9231-f5651b03cb27"; }
      ];

      networking.useDHCP = lib.mkDefault true;

      nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";

      hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
    };
}
