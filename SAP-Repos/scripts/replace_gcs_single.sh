#!/bin/bash

FILE="../gcs-alerting-fm/GCS-OSD/ACI_devices_Outage.yaml"

# Check if alert_handlers[0].type: ServiceNow_v2 exists
if grep -q "type: ServiceNow_v2" "$FILE"; then
  # Replace "GCS" with "GCID" in service_offering
  sed -i '/service_offering:/s/GCS/GCID/' "$FILE"
  echo "Updated $FILE"
else
  echo "Condition not met in $FILE"
fi
