# Fiches d'attaques

## 1. Arrêt des journaux CloudTrail

- **But de l'attaquant :** couper les journaux pour agir sans être vu.
- **Commande :** `stratus detonate aws.defense-evasion.cloudtrail-stop`
- **Trace observée :** `StopLogging`, visible dans Wazuh environ 3 minutes après.
- **Problème :** Wazuh la classe au niveau 3, comme une action banale.
- **Réponse à la main :** relancer le trail avec `aws cloudtrail start-logging`, puis vérifier qui a agi et couper ses accès.
