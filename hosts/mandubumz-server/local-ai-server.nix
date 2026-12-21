{ pkgs, ... }:
let
  home = "/Users/mandubumz";
  models = "${home}/models";
  inherit (import ../../lib/local-ai-models.nix)
    qwen38Ascii
    qwen38Byteshape
    qwen38Unsloth
    qwen35
    ;
  # This 27B GGUF triggers Metal OOM with mmap even when partially offloaded.
  modelPresets = pkgs.writeText "llama-models.ini" ''
    version = 1

    [*]
    c = 32768

    [${qwen38Unsloth.id}]
    c = ${toString qwen38Unsloth.contextWindow}
    load-mode = none
    flash-attn = on
    cache-type-k = q8_0
    cache-type-v = q8_0
    cache-ram = 0
    ctx-checkpoints = 4

    [${qwen38Byteshape.id}]
    model = ${home}/.cache/huggingface/hub/models--byteshape--Qwen3.8-27B-GGUF/snapshots/3fdfbd9b4a618303ad36edb151e95d134ece8c18/Qwen3.8-27B-IQ4_XS-3.84bpw.gguf
    c = ${toString qwen38Byteshape.contextWindow}
    load-mode = none
    flash-attn = on
    cache-type-k = q8_0
    cache-type-v = q8_0
    cache-ram = 0
    ctx-checkpoints = 4
    # spec-type = draft-mtp
    # spec-draft-n-max = 1

    [${qwen38Ascii.id}]
    hf-repo = ${qwen38Ascii.id}
    c = ${toString qwen38Ascii.contextWindow}
    load-mode = none
    flash-attn = on
    cache-type-k = q8_0
    cache-type-v = q8_0
    cache-ram = 0
    ctx-checkpoints = 4

    [${qwen35.id}]
    c = ${toString qwen35.contextWindow}
  '';
in
{
  environment.systemPackages = [ pkgs.llama-cpp ];

  # 85% of this Mac's 18 GiB unified memory.
  launchd.daemons.local-ai-gpu-memory-limit = {
    command = "/usr/sbin/sysctl iogpu.wired_limit_mb=15667";
    serviceConfig.RunAtLoad = true;
  };

  launchd.daemons.local-ai-server = {
    script = ''
      /bin/mkdir -p ${models}
      exec ${pkgs.llama-cpp}/bin/llama-server \
        --models-dir ${models} \
        --models-preset ${modelPresets} \
        --no-models-autoload \
        --models-max 1 \
        --no-mmproj \
        --jinja \
        --host 127.0.0.1 \
        --port 8080 \
        -np 1
    '';

    serviceConfig = {
      UserName = "mandubumz";
      WorkingDirectory = home;
      EnvironmentVariables.HOME = home;
      RunAtLoad = true;
      KeepAlive = true;
      StandardOutPath = "${home}/Library/Logs/llama-server.log";
      StandardErrorPath = "${home}/Library/Logs/llama-server.error.log";
    };
  };
}
