# The private network
resource "google_compute_network" "lab" {
  name                    = "lab-network"
  auto_create_subnetworks = false # we define our own subnet below
}

# Internal addresses for the VMs: 10.10.0.0 to 10.10.0.255
resource "google_compute_subnetwork" "lab" {
  name                     = "lab-subnet"
  network                  = google_compute_network.lab.id
  region                   = "us-central1"
  ip_cidr_range            = "10.10.0.0/24"
  private_ip_google_access = true # reach Google services without a public IP
}

# Allow SSH (22) and Remote Desktop (3389), only through Google's IAP
resource "google_compute_firewall" "iap" {
  name          = "allow-iap-ssh-rdp"
  network       = google_compute_network.lab.id
  direction     = "INGRESS"
  source_ranges = ["35.235.240.0/20"] # Google's IAP addresses

  allow {
    protocol = "tcp"
    ports    = ["22", "3389"]
  }
}