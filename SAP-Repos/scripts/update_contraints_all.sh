#!/bin/bash

DIR="../gcs-alerting-fm"

find "$DIR" -type f -name ".constraints.yaml" | while read -r FILE; do
  if grep -q 'snow_service_offering:.*GCS' "$FILE"; then
    sed -i "/snow_service_offering:/,/^[^ ]/{
      /snow_service_offering:/d
    }" "$FILE"
    sed -i "/alert_handlers:/a\  snow_service_offering:\n    - GCS-Network.*\n    - GCID Network.*\n    - GCID-Network.*" "$FILE"
    echo "Updated $FILE"
  fi
done
