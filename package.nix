{
  lib,
  buildNpmPackage,
  fetchFromGitHub,
}:

buildNpmPackage (finalAttrs: {
  pname = "claude-agent-acp";
  version = "0.54.1";

  src = fetchFromGitHub {
    owner = "zed-industries";
    repo = "claude-agent-acp";
    rev = "v${finalAttrs.version}";
    hash = "sha256-Ykwd1/RH9L/wSEJgc2HdhpDiIiE7wH19v/DQgpFKXFI=";
  };

  npmDepsHash = "sha256-S3bpXFcOW6ZhM7KJ9hVrKIwT4eKg5oqmmloeCx6YnPw=";

  meta = with lib; {
    description = "ACP adapter for the Claude Agent SDK";
    homepage = "https://github.com/zed-industries/claude-agent-acp";
    license = licenses.asl20;
    maintainers = with maintainers; [ muratoffalex ];
    mainProgram = "claude-agent-acp";
  };
})
