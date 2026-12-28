# Correctif temporaire (décembre 2026) : les sources de Prowlarr exigent le SDK
# .NET 10.0.405 alors que nixpkgs 26.11 fournit le 10.0.404.
# On retire cette exigence. À supprimer quand Prowlarr se construit sans lui.
{
  nixpkgs.overlays = [
    (_final: prev: {
      prowlarr = prev.prowlarr.overrideAttrs (old: {
        postPatch = (old.postPatch or "") + ''
          rm -f global.json
        '';
      });
    })
  ];
}
