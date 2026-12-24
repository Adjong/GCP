# A small Linux VM on the private network
resource "google_compute_instance" "linux" {
  name         = "linux-01"
  machine_type = "e2-micro"      # smallest size: 1 GB of memory
  zone         = "us-central1-a"
  resource_policies = [google_compute_resource_policy.nightly_stop.id]

  # The disk it starts from, with Debian 13 installed
  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-13"
      size  = 10 # GB
      type  = "pd-standard"
    }
  }

  # Connect it to our subnet. No access_config block means no public IP.
  network_interface {
    subnetwork = google_compute_subnetwork.lab.id
  }

  # Only start trusted, signed system software
  shielded_instance_config {
    enable_secure_boot = true
  }
}