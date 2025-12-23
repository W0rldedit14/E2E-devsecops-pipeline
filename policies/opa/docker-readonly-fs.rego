package container.security

deny[msg] {
  not input.Config.ReadonlyRootfs
  msg := "Container must use a read-only root filesystem"
}