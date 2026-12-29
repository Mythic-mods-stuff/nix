{ pkgs, ... }:
let
  voidConfig = pkgs.runCommand "void-quickshell-config" { } ''
    mkdir -p "$out"
    cat > "$out/shell.qml" <<'EOF'
    import Quickshell

    ShellRoot {
    }
    EOF
  '';
in
{
  programs.quickshell = {
    enable = true;

    activeConfig = "void";
    configs.void = voidConfig;

    systemd.enable = false;
  };
}
