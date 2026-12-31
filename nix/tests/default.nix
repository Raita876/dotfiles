{
  lib,
  pkgs,
  base,
}:
lib.genAttrs [
  "claude-code"
  "homebrew"
  "agent-skills"
] (name: import (./. + "/${name}.nix") { inherit lib pkgs base; })
