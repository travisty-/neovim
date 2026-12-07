return {
  {
    "ThePrimeagen/harpoon",
    -- stylua: ignore
    keys = {
      { "<leader>h", function() Snacks.picker.pick("harpoon") end, desc = "Harpoon Quick Menu" },
    },
  },
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        sources = {
          harpoon = {
            title = "Harpoon",
            format = "file",
            finder = function()
              local items = {}
              local list = require("harpoon"):list()
              for slot = 1, list:length() do
                local item = list:get(slot)
                if item then
                  local ctx = item.context or {}
                  table.insert(items, {
                    slot = slot,
                    label = tostring(slot),
                    text = item.value,
                    file = item.value,
                    pos = {
                      ctx.row or 0,
                      ctx.col or 0,
                    },
                  })
                end
              end
              return items
            end,
            actions = {
              harpoon_delete = function(picker)
                local list = require("harpoon"):list()
                for _, item in ipairs(picker:selected({ fallback = true })) do
                  list:remove_at(item.slot)
                end
                picker:refresh()
              end,
            },
            win = {
              input = { keys = { ["<C-x>"] = { "harpoon_delete", mode = { "n", "i" } } } },
              list = { keys = { ["dd"] = "harpoon_delete" } },
            },
            confirm = function(picker, item)
              picker:close()
              if item then
                local list = require("harpoon"):list()
                list:select(item.slot)
              end
            end,
          },
        },
      },
    },
  },
  {
    "folke/which-key.nvim",
    opts = function(_, opts)
      opts.spec = opts.spec or {}
      table.insert(opts.spec, { "<leader>1", desc = "Harpoon to File (1-9)" })
      for i = 2, 9 do
        table.insert(opts.spec, { "<leader>" .. i, hidden = true })
      end
      return opts
    end,
  },
}
