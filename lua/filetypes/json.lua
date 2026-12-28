vim.filetype.add({
  filename = {
    ["devbox.lock"] = "json",
  },
  pattern = {
    [".*openapi.*%.json"] = "json.openapi",
  },
})
