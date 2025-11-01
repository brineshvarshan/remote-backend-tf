provider "google" {
  credentials = file("/home/user/terraform/terraform-demo-project-476606-333b70d55676.json")
  project     = "terraform-demo-project-476606"   # 👈 Replace with your actual project ID
  region      = "us-central1"
  zone        = "us-central1-a"
}

resource "google_compute_instance" "my_vm" {
  name         = "my-simple-vm"
  machine_type = "e2-micro"      # ✅ Free-tier eligible
  zone         = "us-central1-a"

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"   # OS image
    }
  }

  network_interface {
    network = "default"
    access_config {}   # Gives external IP
  }
}

resource "google_storage_bucket" "my_bucket" {
  name          = "my-tf-bucket-brinesh-476606"
  location      = "US"
  storage_class = "STANDARD"
  force_destroy = true
}
                      