local M = {}

-- Register the "rex" backend with sidekick, so `cli.mux.backend = "rex"` works.
-- Does nothing outside Rex, or inside tmux, which can inherit the REX_* variables.
function M.setup()
  if not vim.env.REX_BLOCK or vim.env.TMUX then
    return
  end
  require("sidekick.cli.session").register("rex", require "rh.sidekick-rex.backend")

  -- sidekick checks the backend name against its own list ("tmux", "zellij")
  local Config = require "sidekick.config"
  local validate = Config.validate
  Config.validate = function(key, t)
    if key == "cli.mux.backend" and type(t) == "table" then
      t = vim.list_extend({ "rex" }, t)
    end
    return validate(key, t)
  end
end

return M
