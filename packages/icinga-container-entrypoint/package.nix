{ buildGoModule, fetchFromGitHub }:
buildGoModule rec {
  pname = "icinga-container-entrypoint";
  version = "0-unstable-2026-12-08";

  src = fetchFromGitHub {
    owner = "Icinga";
    repo = "docker-icinga2";
    rev = "af95b2b413fba211beec06c2c8a60cd2af45889e";
    sha256 = "sha256-l6rJPhxxulG2KV2HDvxL96piDSFV/NjQmAMpt9PVoaI=";
  };
  sourceRoot = "${src.name}/entrypoint";

  vendorHash = "sha256-g5PB30YmeHitZZiY2Y7r0bnALu8SuN81uA1chTkQMM8=";

  meta = {
    mainProgram = "entrypoint";
  };
}
