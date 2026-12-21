{
  config,
  ...
}:
let
  routerUrl = "http://127.0.0.1:8080";
  inherit (import ../../lib/local-ai-models.nix)
    qwen38Ascii
    qwen38Byteshape
    qwen38Unsloth
    qwen35
    ;
  qwen38Compaction = {
    reserveTokens = 8192;
    keepRecentTokens = 8192;
  };
  qwen38Override = { contextWindow, ... }: {
    inherit contextWindow;
    reasoning = true;
    thinkingLevelMap = {
      off = "off";
      minimal = null;
      low = "low";
      medium = "medium";
      high = null;
      xhigh = "xhigh";
      max = null;
    };
    compat = {
      thinkingFormat = "chat-template";
      chatTemplateKwargs = {
        enable_thinking."$var" = "thinking.enabled";
        preserve_thinking = true;
        reasoning_effort = {
          "$var" = "thinking.effort";
          omitWhenOff = true;
        };
      };
    };
  };
in
{
  programs.pi-coding-agent = {
    enable = true;

    settings = {
      defaultProvider = "llama.cpp";
      defaultModel = qwen38Ascii.id;
      modelThinkingLevels = {
        "llama.cpp/${qwen38Ascii.id}" = "xhigh";
        "llama.cpp/${qwen38Byteshape.id}" = "xhigh";
        "llama.cpp/${qwen38Unsloth.id}" = "xhigh";
        "llama.cpp/${qwen35.id}" = "medium";
      };
      compaction.modelOverrides = {
        "llama.cpp/${qwen38Ascii.id}" = qwen38Compaction;
        "llama.cpp/${qwen38Byteshape.id}" = qwen38Compaction;
        "llama.cpp/${qwen38Unsloth.id}" = qwen38Compaction;
      };
    };

    models.providers."llama.cpp".modelOverrides = {
      "${qwen38Ascii.id}" = qwen38Override qwen38Ascii;
      "${qwen38Byteshape.id}" = qwen38Override qwen38Byteshape;
      "${qwen38Unsloth.id}" = qwen38Override qwen38Unsloth;
      "${qwen35.id}" = {
        inherit (qwen35) contextWindow;
        reasoning = true;
        thinkingLevelMap = {
          off = "off";
          minimal = null;
          low = null;
          medium = "medium";
          high = null;
          xhigh = null;
          max = null;
        };
        compat.thinkingFormat = "qwen-chat-template";
      };
    };
  };

  home.file."${config.programs.pi-coding-agent.configDir}/settings.json".force = true;
  home.file."${config.programs.pi-coding-agent.configDir}/models.json".force = true;

  home.sessionVariables = {
    LLAMA_BASE_URL = routerUrl;
    ACP_AUTO_UPDATE = "0";
  };

  programs.nushell.extraEnv = ''
    $env.LLAMA_BASE_URL = "${routerUrl}"
    $env.ACP_AUTO_UPDATE = "0"
  '';
}
