{
  lib,
  buildNpmPackage,
  fetchFromGitHub,
}:

buildNpmPackage (finalAttrs: {
  pname = "claude-agent-acp";
  version = "0.19.2";

  src = fetchFromGitHub {
    owner = "zed-industries";
    repo = "claude-agent-acp";
    rev = "v${finalAttrs.version}";
    hash = "sha256-MGy6hdOwIASh4qirCaQBF2czVWEkYiRzqXMm9qun5Tk=";
  };

  npmDepsHash = "sha256-UZJZfGmmbHKSlRXmIC5hqZNTJ5k3EQO79mGjWaKtgDE=";

  meta = with lib; {
    description = "ACP adapter for the Claude Agent SDK";
    homepage = "https://github.com/zed-industries/claude-agent-acp";
    license = licenses.asl20;
    maintainers = with maintainers; [ muratoffalex ];
    mainProgram = "claude-agent-acp";
  };
})
