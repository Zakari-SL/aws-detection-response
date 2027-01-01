#!/bin/bash
# Envoie tes règles dans Wazuh, les vérifie, puis redémarre
set -e
cd ~/wazuh-docker/single-node
W=/var/ossec
R=$W/etc/rules/local_rules.xml
docker compose cp ~/aws-detection-response/wazuh/local_rules.xml wazuh.manager:$R
docker compose exec wazuh.manager chown wazuh:wazuh $R
docker compose exec wazuh.manager $W/bin/wazuh-analysisd -t
docker compose exec wazuh.manager $W/bin/wazuh-control restart
