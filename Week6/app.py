import os
import ujson
from datetime import datetime, timezone

# Create the data directory if it doesn't exist
os.makedirs("/data", exist_ok=True)

# File stored inside the volume
file_path = "/data/visits.jsonl"

# Create a new record
record = {
    "message": "Hello from Docker Volume!",
    "timestamp": datetime.now(timezone.utc).isoformat()
}

# Save the record
with open(file_path, "a") as file:
    file.write(ujson.dumps(record) + "\n")

# Display all saved records
print("Saved records:")
with open(file_path, "r") as file:
    print(file.read())