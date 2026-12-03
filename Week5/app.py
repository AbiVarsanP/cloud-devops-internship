import ujson

message = {
    "greeting": "Hello from Docker!",
    "status": "My multi-stage build practice is running."
}

print(ujson.dumps(message, indent=2))