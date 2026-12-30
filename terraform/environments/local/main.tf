# A throwaway web server, to practise plan, apply and destroy without Azure
resource "docker_image" "nginx" {
  name = "nginx:1.30-alpine"
}

resource "docker_container" "web" {
  name  = "terraform-test"
  image = docker_image.nginx.image_id

  ports {
    internal = 80
    external = var.port
  }
}
