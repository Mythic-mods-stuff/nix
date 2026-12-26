{ ... }:

{
  programs.nixvim.plugins.blink-cmp = {
    enable = true;

    settings = {
      keymap = {
        preset = "super-tab";
      };
      
      completion = {
        documentation = {
          auto_show = true;
          auto_show_delay_ms = 300;
        };
      };
      
      sources = {
        default = [
          "lsp"
          "path"
          "snippets"
          "buffer"
        ];
      };

      signature = {
        enabled = true;
      };
    };
  };
}
