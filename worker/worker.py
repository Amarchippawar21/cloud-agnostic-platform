import os
import time
import redis

client = redis.Redis(
    host=os.getenv("REDIS_HOST", "redis"),
    port=6379,
    decode_responses=True
)

print("Redis Worker started", flush=True)

while True:
    try:
        job = client.brpop("jobs", timeout=5)

        if job:
            job_data = job[1]
            print(f"Processing job: {job_data}", flush=True)
            time.sleep(2)
            print(f"Completed job: {job_data}", flush=True)

    except Exception as error:
        print(f"Worker error: {error}", flush=True)
        time.sleep(5)
