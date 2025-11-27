{
  flake.modules.nixvim.custom =
    { pkgs, ... }:
    {
      extraPackages = with pkgs; [ gnumake ];

      keymaps = [
        {
          action = "<cmd>make<CR>";
          key = "<leader>r";
        }
      ];
    };
}
