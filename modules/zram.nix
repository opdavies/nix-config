{
  flake.nixosModules.pc.zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 90;
  };
}
