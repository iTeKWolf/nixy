{pkgs, ...}: {
  # Surveillance de la santé des disques (SMART)
  services.smartd = {
    enable = true;
    # -a : surveiller tous les indicateurs
    # -s : test court le dimanche à 13 h, test long le 15 du mois à 1 h
    defaults.autodetected = "-a -s (S/../../7/13|L/../15/./01)";
  };
  environment.systemPackages = [pkgs.smartmontools];
}
