#!/bin/bash

SEARCH_DIR="${1:-.}"

# Find YAML files with ServiceNow_v2 in the first alert handler
for file in $(grep -rl --include="*.yaml" "type: ServiceNow_v2" "$SEARCH_DIR"); do
    # Check if the first alert_handler has service_offering with GCS
    # Use awk to find the first alert_handler and replace GCS with GCID in service_offering
    if awk '/alert_handlers:/,0' "$file" | grep -q "type: ServiceNow_v2"; then
        awk '
        BEGIN {in_handler=0; handler_count=0}
        /alert_handlers:/ {in_handler=1; next}
        in_handler && /^\s*-\s*type:\s*ServiceNow_v2/ {handler_count++; next}
        in_handler && handler_count==1 && /service_offering:/ {
            sub(/GCS/, "GCID")
        }
        {print}
        ' "$file" > "$file.tmp" && mv "$file.tmp" "$file"
        echo "$file" >> matching_files.txt
    fi
done

echo "Updated files listed in matching_files.txt""
