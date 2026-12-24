{ pkgs, ... }:
{
  # See full reference at https://devenv.sh/reference/options/

  # https://devenv.sh/languages/
  languages = {
    java = {
      enable = true;
      jdk.package = pkgs.jdk17;
      maven.enable = true;
    };
  };

  # https://devenv.sh/packages/
  # https://search.nixos.org/packages
  # Note that the JDK and Maven are already pulled in through the `languages.java` props.
  packages = with pkgs; [
    # Basic utilities
    curl
    git
    go-task
    gnupg

    # Packages specific to the CI/CD pipeline
    gh # https://cli.github.com/ # GitHub CLI tool
    git-cliff # https://github.com/orhun/git-cliff + https://git-cliff.org/docs/ # Highly customizable Changelog Generator

    # Packages for the local development loop
    mvnd # https://github.com/apache/maven-mvnd # Apache Maven Daemon
  ];

  git-hooks.hooks = {
    # Basics
    gitlint.enable = true;
    no-commit-to-branch.enable = true;
    trim-trailing-whitespace.enable = true;

    # Avoid unintentional leeks (is it overkill? sure. do we trim the list? heck no.)
    detect-aws-credentials.enable = true;
    detect-private-keys.enable = true;
    gitleaks.enable = true;
    ripsecrets.enable = true;
    trufflehog.enable = true;

    # Keep nix files nice and tidy
    deadnix.enable = true;
    nixfmt.enable = true;
    shellcheck.enable = true;
    statix.enable = true;

    # Keep Github Actions nice and tidy
    actionlint.enable = true;
    zizmor.enable = true;

    # Additional formatters
    markdownlint = {
      enable = true;
      settings.configuration = {
        MD013 = {
          line_length = 120;
        };
        MD033 = false;
        MD034 = false;
      };
    };
    yamllint = {
      enable = true;
      settings.configuration = ''
        extends: relaxed
        rules:
          line-length:
            max: 180
      '';
    };
  };

  enterShell = ''
    # Do nothing
  '';

  enterTest = ''
    # Do nothing
  '';
}
