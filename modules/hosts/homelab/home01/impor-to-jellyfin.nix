{ inputs, lib, ... }:

{
  flake.modules.nixos."nixosConfigurations/home01" =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        (writeShellApplication {
          name = "import-to-jellyfin";

          text = ''
            source_path="/home/opdavies/import"

            ls "$source_path"

            mapfile -t files < <(find "$source_path" -type f -name "*.mp4")

            for filepath in "''${files[@]}"; do
              echo "Moving $filepath..."

              filename="$(basename "$filepath")"
              filename_without_extension="''${filename%.mp4}"

              destination_path="/mnt/media/jellyfin/Movies/$filename_without_extension"

              mkdir -vp "$destination_path"

              mv -v "$source_path/$filename" "$destination_path"
            done

            echo "Updating directory permissions..."

            chown -R jellyfin:media /mnt/media/jellyfin

            echo "Finished."
          '';
        })
      ];
    };
}
