{ config, lib, pkgs, ... }:

{
  options.myModules.user.tilix.enable = lib.mkEnableOption "Tilix terminal emulator";

  # Garante que o pacote Tilix está instalado para o usuário
  config = lib.mkIf config.myModules.user.tilix.enable {
  
    home.packages = [ pkgs.tilix ];

    # Converte o seu JSON de cores diretamente para o formato dconf do Home Manager
    dconf.settings = {
      "com/gnumake/tilix/profiles/2b7c4080-0ddd-46c5-8f23-563fd3ba789d" = {
        name = "Custom-1";
        visible-name = "Custom-1";
        background-color = "#263238";
        badge-color = "#AC7EA8";
        bold-color = "#3584E4";
        cursor-background-color = "#5E5C64";
        cursor-foreground-color = "#57E389";
        foreground-color = "#39F31B";
        highlight-background-color = "#5E5C64";
        highlight-foreground-color = "#F8E45C";
        palette = [
          "#252525" "#F66151" "#C3D82C" "#FFC135"
          "#62A0EA" "#D81B60" "#1174EE" "#DEDDDA"
          "#708284" "#ED333B" "#C3D82C" "#F8E45C"
          "#42A5F5" "#D81B60" "#2BE1D6" "#F6F5F4"
        ];
        use-badge-color = false;
        use-bold-color = false;
        use-cursor-color = false;
        use-highlight-color = false;
        use-theme-colors = false;
      };

      # Define o perfil acima como o perfil padrão do Tilix
      "com/gnumake/tilix" = {
        default-profile = "2b7c4080-0ddd-46c5-8f23-563fd3ba789d";
      };
    };
  };
}
