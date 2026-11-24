{ lib, ... }: let
  targets = {
    # Google interprets names starting with "Play" as radio requests.
    home = { name = "Radio Jackie on Home"; room = "Living Room"; };
    floor_0 = { name = "Radio Jackie on Floor 0"; room = "Living Room"; };
    floor_1 = { name = "Radio Jackie on Floor 1"; room = "Bedroom"; };
    attic = { name = "Radio Jackie on Attic"; room = "Attic"; };
  };
  playRadioJackie = target: {
    action = "media_player.play_media";
    target.entity_id = "media_player.${target}";
    data = {
      media_content_id = "http://media.radiojackie.com:5873/";
      media_content_type = "audio/aac";
    };
  };
in {
  "configuration.yaml" = {
    script = lib.mapAttrs' (target: { name, ... }: lib.nameValuePair "jackie_radio_${target}" {
      alias = name;
      sequence = [ (playRadioJackie target) ];
    }) targets;

    google_assistant.entity_config = lib.mapAttrs' (target: scene:
      lib.nameValuePair "script.jackie_radio_${target}" (scene // { expose = true; })
    ) targets;
  };
}
