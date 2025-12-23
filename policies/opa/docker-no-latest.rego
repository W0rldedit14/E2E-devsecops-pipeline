package container.security

deny[msg] {
  contains(input.RepoTags[_], ":latest")
  msg := "Image tag 'latest' is not allowed"
}