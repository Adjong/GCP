# Stop VMs every evening. There is no automatic start.
resource "google_compute_resource_policy" "nightly_stop" {
  name   = "nightly-stop"
  region = "us-central1"

  instance_schedule_policy {
    time_zone = "America/Chicago"

    vm_stop_schedule {
      schedule = "0 17 * * *" # minute 0, hour 17, every day
    }
  }
}