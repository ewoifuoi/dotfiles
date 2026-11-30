return {

  {

    "nvim-treesitter/nvim-treesitter",

    opts = function(_, opts)

      opts.ensure_installed = opts.ensure_installed or {}

      vim.list_extend(opts.ensure_installed, { "c", "cpp" })

    end,

  },

  {

    "nvim-treesitter/nvim-treesitter-textobjects",

    dependencies = { "nvim-treesitter/nvim-treesitter" },

    event = { "BufReadPost", "BufNewFile" },

    config = function()

      require("nvim-treesitter-textobjects").setup {

        select = { lookahead = true },

        move = { set_jumps = true },

      }



      local select = require "nvim-treesitter-textobjects.select"

      local move = require "nvim-treesitter-textobjects.move"

      local map = vim.keymap.set



      for key, query in pairs {

        af = "@function.outer",

        ["if"] = "@function.inner",

        ac = "@class.outer",

        ic = "@class.inner",

      } do

        map({ "x", "o" }, key, function()

          select.select_textobject(query, "textobjects")

        end)

      end
      map({ "n", "x", "o" }, "]f", function() move.goto_next_start("@function.outer", "textobjects") end)

      map({ "n", "x", "o" }, "]c", function() move.goto_next_start("@class.outer", "textobjects") end)

      map({ "n", "x", "o" }, "[f", function() move.goto_previous_start("@function.outer", "textobjects") end)

      map({ "n", "x", "o" }, "[c", function() move.goto_previous_start("@class.outer", "textobjects") end)

    end,

  },

  {

    "nvim-treesitter/nvim-treesitter-context",

  },

}
