# A Windows Server VM on the same private network
resource "google_compute_instance" "windows" {
  name         = "windows-01"
  machine_type = "e2-standard-2" # 2 vCPU, 8 GB of memory
  zone         = "us-central1-a"
  resource_policies = [google_compute_resource_policy.nightly_stop.id]

  boot_disk {
    initialize_params {
      image = "windows-cloud/windows-2025"
      size  = 50 # GB
      type  = "pd-balanced" # faster disk, Windows needs it
    }
  }

  # No public IP
  network_interface {
    subnetwork = google_compute_subnetwork.lab.id
  }

  shielded_instance_config {
    enable_secure_boot = true
  }
}