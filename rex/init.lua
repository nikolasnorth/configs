local terminal = "com.superlogical.terminal"

local function block_title(session_id, block)
  if block.creator_name ~= terminal then
    return block.label
  end
  local r = rex.call(terminal .. ".title", {
    session_id = session_id,
    block_id = block.block_id,
    args = {},
  })
  if r and r.title and r.title ~= "" then
    return r.title
  end
  return block.label
end

local function window_blocks(window)
  local blocks = {}
  for _, layer in ipairs(window.layers or {}) do
    for _, block in ipairs(layer.blocks or {}) do
      table.insert(blocks, block)
    end
  end
  return blocks
end

local function tab_items(current_session_id)
  local items = {}
  local sessions = (rex.call("session.list") or {}).sessions or {}
  for _, session in ipairs(sessions) do
    local view = rex.call("session.view", { session_id = session.session_id })
    for _, window in ipairs((view and view.windows) or {}) do
      local focused, others = nil, {}
      for _, block in ipairs(window_blocks(window)) do
        local t = block_title(session.session_id, block)
        if block.block_id == window.focused_block_id then
          focused = t
        elseif t and t ~= "" then
          table.insert(others, t)
        end
      end
      local default_label = window.label:match("^Window %x+$") ~= nil
      local title = (not default_label and window.label) or focused or window.label
      local subtitle_parts = {}
      if #sessions > 1 then
        table.insert(subtitle_parts, session.label)
      end
      if title ~= focused and focused then
        table.insert(subtitle_parts, focused)
      end
      for _, t in ipairs(others) do
        table.insert(subtitle_parts, t)
      end
      local is_current = session.session_id == current_session_id
        and window.window_id == view.active_window_id
      table.insert(items, {
        id = session.session_id .. "|" .. window.window_id,
        title = title,
        subtitle = table.concat(subtitle_parts, " · "),
        icon = "terminal",
        detail = is_current and "current" or nil,
      })
    end
  end
  return items
end

rex.action{
  name = "switch_tab",
  title = "Switch Tab…",
  keywords = "tab window switch go jump",
  run = function(ctx, args)
    local choice = rex.ui.pick{
      title = "Switch tab",
      placeholder = "Filter tabs",
      items = tab_items(ctx.session_id),
    }
    if choice == nil then return end
    local session_id, window_id = choice:match("^(.-)|(.*)$")
    rex.client.queue("session.select", {
      session_id = session_id,
      window_id = window_id,
    })
  end,
}

rex.bind("cmd+k", "switch_tab")
