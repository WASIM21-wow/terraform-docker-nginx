terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.1"
    }
  }
}

provider "docker" {
  host = "unix:///var/run/docker.sock"
}

# Step A: Download the Nginx image
resource "docker_image" "nginx_img" {
  name         = "nginx:latest"
  keep_locally = true
}

# Step B: Start a container using that image
resource "docker_container" "nginx_server" {
  image = docker_image.nginx_img.image_id
  name  = "my-terraform-nginx"

  ports {
    internal = 80
    external = 8080
  }
}

