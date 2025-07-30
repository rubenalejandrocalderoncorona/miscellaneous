#!/bin/bash

FILE="../gcs-alerting-fm/CCLOUD-NETWORK-LB/.constraints.yaml"

if grep -q 'snow_service_offering:.*GCS' "$FILE"; then
  # Extract the original line
  ORIGINAL=$(grep 'snow_service_offering:' "$FILE")
  # Remove the original line and add the new block
  sed -i "/snow_service_offering:/,/^[^ ]/{
    /snow_service_offering:/d
  }" "$FILE"
  # Insert the new block after 'alert_handlers:'
  sed -i "/alert_handlers:/a\  snow_service_offering:\n    - GCS-Network.*\n    - GCID Network.*\n    - GCID-Network.*" "$FILE"
  echo "Updated $FILE"
else
  echo "No GCS snow_service_offering found in $FILE"
fi
