#!/bin/bash

DIR="../gcs-alerting-fm"
LOGFILE="changes.txt"
> "$LOGFILE" # Clear log file at start

find "$DIR" -type f -name "*.yaml" | while read -r FILE; do
  if grep -q "type: ServiceNow_v2" "$FILE"; then
    # Find all lines with service_offering containing "GCS"
    grep -n 'service_offering:.*GCS' "$FILE" | while IFS=: read -r LINENO LINE; do
      OLD_VALUE=$(echo "$LINE" | sed 's/^[[:space:]]*service_offering:[[:space:]]*//')
      NEW_VALUE=$(echo "$OLD_VALUE" | sed 's/GCS/GCID/g')
      # Log the change
      echo "File: $FILE" >> "$LOGFILE"
      echo "Line: $LINENO" >> "$LOGFILE"
      echo "Old: $OLD_VALUE" >> "$LOGFILE"
      echo "New: $NEW_VALUE" >> "$LOGFILE"
      echo "---" >> "$LOGFILE"
    done
    # Perform the actual replacement
    sed -i '/service_offering:/s/GCS/GCID/g' "$FILE"
  fi
done
echo "All changes logged to $LOGFILE"
