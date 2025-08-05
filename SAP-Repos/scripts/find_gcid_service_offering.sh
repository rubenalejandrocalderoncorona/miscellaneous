#!/bin/bash

# filepath: /home/racalderonc/SAP-Repos/gcs-alerting-fm/find_gcid_service_offering.sh

cd /home/racalderonc/SAP-Repos/gcs-alerting-fm

find . -type f -name '*.yaml' | while read -r file; do
    # Extract values for service_offering and snow_service_offering containing GCID
    grep -E 'service_offering:.*GCID|snow_service_offering:.*GCID' "$file" | \
    sed -E 's/.*service_offering:[[:space:]]*//;s/.*snow_service_offering:[[:space:]]*//'
done | sort | uniq > gcid_service_offering_values.txt

echo "Values written to gcid_service_offering_values.txt"
