terraform {
  backend "gcs" {
    bucket = "my-tf-bucket-brinesh-476606"   # 👈 replace with your actual bucket name
    prefix = "terraform/state"               # folder path inside bucket to store state
  }
}