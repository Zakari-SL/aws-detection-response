# Détection et réponse aux attaques sur AWS

Projet personnel de Zakari Boudache, étudiant en M1 Cybersécurité & Cloud à l'EFREI Paris.

**Objectif :** attaquer mon propre compte AWS de test, détecter chaque attaque, puis la bloquer automatiquement.

**Outils :** Terraform, AWS CloudTrail, Wazuh, Sigma, Stratus Red Team, Lambda (Python), GitHub Actions.

**État :** projet en cours, commencé en janvier 2027.

**Audit Checkov :** de 16 à 10 contrôles échoués après correction, 2 exceptions justifiées dans le code.

**Première détection :** arrêt des journaux CloudTrail, passé du niveau 3 au niveau 12 grâce à une règle Wazuh personnalisée, alerte reçue en 6 min 19 s.

**Première détection :** arrêt des journaux CloudTrail, passé du niveau 3 au niveau 12 grâce à une règle Wazuh personnalisée, alerte reçue en 6 min 19 s.
