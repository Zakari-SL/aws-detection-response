#!/bin/bash
# Fin de séance : nettoie les attaques encore actives, puis détruit la cible
ACTIVES=$(stratus status | grep -E 'WARM|DETONATED' | cut -d'|' -f2)
[ -z "$ACTIVES" ] || stratus cleanup --force $ACTIVES
cd ~/aws-detection-response/terraform/cible && terraform destroy
