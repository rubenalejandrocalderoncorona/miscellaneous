#!/bin/bash

# filepath: /home/racalderonc/SAP-Repos/gcs-alerting-fm/fix_yaml_indentation.sh

cd /home/racalderonc/SAP-Repos/gcs-alerting-fm

find . -type f -name '*.constraints.yaml' | while read -r file; do
    # Fix indentation for snow_service_offering under alert_handlers
    sed -i '/^alert_handlers:$/{
        n
        s/^snow_service_offering:/  snow_service_offering:/
    }' "$file"
done

echo "Indentation fixed for snow_service_offering."
