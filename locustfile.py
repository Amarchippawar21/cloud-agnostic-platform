from locust import HttpUser, task, between

class CloudPlatformUser(HttpUser):
    wait_time = between(1, 2)

    @task(3)
    def api_home(self):
        self.client.get("/")

    @task(1)
    def health_check(self):
        self.client.get("/healthz")
