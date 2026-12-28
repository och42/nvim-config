vim.filetype.add({
  filename = {
    [".gitlab-ci.yml"] = "yaml.gitlab",
  },
  pattern = {
    [".*openapi.*%.ya?ml"] = "yaml.openapi",
    ["compose%.ya?ml"] = "yaml.docker-compose",
    ["compose%.override%.ya?ml"] = "yaml.docker-compose",
    ["docker%-compose.*%.ya?ml"] = "yaml.docker-compose",
  },
})
