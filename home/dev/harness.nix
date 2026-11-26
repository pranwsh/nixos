{ inputs, pkgs, ... }: {
  imports = [
    inputs.harness.homeManagerModules.default
  ];

  programs.harness = {
    enable = true;
    llmApiKeyFile = "/run/secrets/ninerouter_key";

    settings = {
      llm = {
        base_url = "http://localhost:20128/v1";
        model = "oc/muse-spark-1.3-contributor-free";
      };
      agent.max_iterations = 128;
      session.enabled = true;
      shell = {
        default_timeout_ms = 30000;
        max_timeout_ms = 120000;
        max_output_bytes = 65536;
        max_capture_bytes = 1048576;
        max_jobs = 32;
        max_job_time_ms = 600000;
        max_job_output_bytes = 262144;
      };
      mcp.servers.jira = {
        command = toString (
          pkgs.writeShellScript "harness-jira-mcp" ''
            export JIRA_URL="https://ibm-codelab.atlassian.net/"
            export JIRA_USERNAME="srikumar@ucdavis.edu"
            export JIRA_API_TOKEN="$(< /run/secrets/atlassian_key)"
            exec ${pkgs.uv}/bin/uvx mcp-atlassian
          ''
        );
      };
      mcp.servers.exa = {
        command = "nix";
        args = [
          "shell"
          "nixpkgs#nodejs_22"
          "--command"
          "npx"
          "-y"
          "mcp-remote"
          "https://mcp.exa.ai/mcp"
        ];
      };
    };
  };
}
