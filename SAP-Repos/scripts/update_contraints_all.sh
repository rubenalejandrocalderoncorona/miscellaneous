#!/bin/bash

# filepath: /home/racalderonc/SAP-Repos/gcs-alerting-fm/update_constraints.sh

cd /home/racalderonc/SAP-Repos/gcs-alerting-fm

find . -name '*.constraints.yaml' | while read -r file; do
    if grep -q 'snow_service_offering:.*GCS' "$file"; then
        orig=$(grep 'snow_service_offering:' "$file" | sed 's/.*snow_service_offering:[[:space:]]*//')
        gcid=$(echo "$orig" | sed 's/GCS/GCID/g')
        new_list="snow_service_offering:\n    - $orig\n    - $gcid"
        sed -i "/snow_service_offering:/c\\$new_list" "$file"
        echo "Updated $file"
    fi
done
