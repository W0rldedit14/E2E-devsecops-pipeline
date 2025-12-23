package container.security

deny[msg] {
  input.config.User == "root"
  msg := "Container must not run as root user"
}