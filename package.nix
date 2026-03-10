{
  lib,
  buildNpmPackage,
  fetchFromGitHub,
}:

buildNpmPackage (finalAttrs: {
  pname = "claude-agent-acp";
  version = "0.21.0";

  src = fetchFromGitHub {
    owner = "zed-industries";
    repo = "claude-agent-acp";
    rev = "v${finalAttrs.version}";
    hash = "sha256-6c6bHuso3diW5ZfHiM2xcxGDTNG0LIL0TZd0MFVpW/E=";
  };

  npmDepsHash = "sha256-UtiIcjgNCYMFrRpO5AlUbOyutJ3ipwIbcpMi2BqawEk=";

  meta = with lib; {
    description = "ACP adapter for the Claude Agent SDK";
    homepage = "https://github.com/zed-industries/claude-agent-acp";
    license = licenses.asl20;
    maintainers = with maintainers; [ muratoffalex ];
    mainProgram = "claude-agent-acp";
  };
})
