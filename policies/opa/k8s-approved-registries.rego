package kubernetes.security

approved_registries := {
  "docker.io/devsecops",
  "ghcr.io/your-org"
}

deny[msg] {
  container := input.spec.containers[_]
  image := container.image
  not startswith(image, registry)
  registry := approved_registries[_]
  msg := sprintf("Image %s is not from an approved registry", [image])
}