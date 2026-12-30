{ pkgs, ... }:

{
  languages.go.enable = true;

  languages.javascript = {
    enable = true;
    package = pkgs.nodejs_24;
    yarn.enable = true;
  };

  languages.python = {
    enable = true;
    package = pkgs.python312;
  };

  languages.dotnet = {
    enable = true;
    package = pkgs.dotnetCorePackages.sdk_10_0;
  };

  packages = with pkgs; [
    pulumi-bin
    pulumictl
    golangci-lint
  ];

  enterTest = ''
    go version
    node --version
    yarn --version
    python3 --version
    dotnet --version
    pulumi version
    pulumictl version
    golangci-lint --version
  '';
}
