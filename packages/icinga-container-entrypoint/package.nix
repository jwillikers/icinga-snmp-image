{ buildGoModule, fetchFromGitHub }:
buildGoModule rec {
  pname = "icinga-container-entrypoint";
  version = "0-unstable-2026-11-30";

  src = fetchFromGitHub {
    owner = "Icinga";
    repo = "docker-icinga2";
    rev = "ac8fd05af669a2842cade133de0a3c3a5b378194";
    sha256 = "sha256-Vy1mMV2bBPpPqnfSzwTWiEKcgf3mxlsSyjNBBZIvvQM=";
  };
  sourceRoot = "${src.name}/entrypoint";

  vendorHash = "sha256-80+6QM7uo+PoZmDcaXmnRR3LEmUbxLrWwlyoNeALRoo=";

  meta = {
    mainProgram = "entrypoint";
  };
}
