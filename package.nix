{
  lib,
  buildNpmPackage,
  fetchFromGitHub,
}:

buildNpmPackage (finalAttrs: {
  pname = "claude-agent-acp";
  version = "0.20.2";

  src = fetchFromGitHub {
    owner = "zed-industries";
    repo = "claude-agent-acp";
    rev = "v${finalAttrs.version}";
    hash = "sha256-0Oovlv7mkU0BqsNM7RFv5Be+umpmYy29bdmCuQcUheE=";
  };

  npmDepsHash = "sha256-DjkQUcx/osL+ZBJF7hOQT3qWlaKkB91VelJxReKbOO4=";

  meta = with lib; {
    description = "ACP adapter for the Claude Agent SDK";
    homepage = "https://github.com/zed-industries/claude-agent-acp";
    license = licenses.asl20;
    maintainers = with maintainers; [ muratoffalex ];
    mainProgram = "claude-agent-acp";
  };
})
