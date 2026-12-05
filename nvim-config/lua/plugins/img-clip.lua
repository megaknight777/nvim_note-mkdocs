return {
  "HakonHarnes/img-clip.nvim",
  event = "VeryLazy",
  opts = {
    default = {
      dir_path = "assets",
      file_name = "%Y-%m-%d-%H-%M-%S",
      relative_to_current_file = true,
      prompt_for_file_name = false,
    },
    filetypes = {
      markdown = {
        url_encode_path = true,
        template = "![$CURSOR]($FILE_PATH)",
      },
    },
  },
  keys = {
    { "<leader>p", "<cmd>PasteImage<cr>", desc = "Вставить картинку из буфера" },
  },
}
