{ moduleWithSystem, ... }:
{
  flake.homeModules.extraPackages = moduleWithSystem (
    { inputs', ... }:
    { pkgs, ... }:
    {

      nixpkgs.config.allowUnfree = true;
      home.packages =
        with pkgs;
        [
          hollywood
          gamemode
          clonehero
          bottles
          go
          playwright-driver
          hmcl
          kdePackages.kdenlive
          speedtest-cli
          translate-shell
          oversteer
          mangohud
          # nvtopPackages.nvidia
          calibre
          podman-compose
          protontricks
          sshfs
          gnome-boxes
          twitch-cli
          gcc
          prismlauncher
          krita
          opencode

          apx
          luciole
          qbittorrent

          rbw
          pinentry-qt
        ]
        # NOTE:
        # unstable packages
        ++ (with inputs'.unstable.legacyPackages; [

          (writeScriptBin "get-comments" ''
            ${yt-dlp}/bin/yt-dlp --write-comments --no-download $@
          '')

          crystal

          dolphin-emu
          stremio-linux-shell
          yt-dlp
        ]);
    }
  );
}
