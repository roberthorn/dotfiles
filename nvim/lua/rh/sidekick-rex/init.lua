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

-- Sidekick's focus command only handles terminals displayed inside Neovim.
function M.focus()
  local panes = {}
  for _, state in ipairs(require("sidekick.cli.state").get { attached = true }) do
    local session = state.session
    if session and session.backend == "rex" and session.rex_block_id ~= vim.env.REX_BLOCK then
      panes[#panes + 1] = session
    end
  end

  if #panes == 0 then
    require("sidekick.util").warn("No Sidekick agent attached in Rex")
  elseif #panes == 1 then
    panes[1]:focus()
  else
    vim.ui.select(panes, {
      prompt = "Focus attached agent",
      format_item = function(session)
        return ("%s: %s (%s)"):format(session.tool.name, vim.fn.fnamemodify(session.cwd, ":~"), session.rex_block_id)
      end,
    }, function(session)
      if session then
        session:focus()
      end
    end)
  end
end

return M
