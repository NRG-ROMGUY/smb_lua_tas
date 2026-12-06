while true do
  local state = memory.readbyte(0x001D)
  local keys = joypad.get(1)

  -- 1. 空中跳躍自動倒跳
  if state == 1 then
    memory.writebyte(0x0033, 2)
  end

  -- 2. 全地圖 0 限制穿牆（從 X = 0 開始任何牆壁都能直接穿）
  if keys.right and (state == 0 or state == 1) then
    local x_speed = memory.readbytesigned(0x0057)
    if x_speed == 0 then
      local page = memory.readbyte(0x006D)
      local cur_x = memory.readbyte(0x0086)
      local next_x = cur_x + 3
      if next_x >= 256 then
        memory.writebyte(0x006D, (page + 1) % 256)
        next_x = next_x - 256
      end
      memory.writebyte(0x0086, next_x)
    end
  end

  emu.frameadvance()
end
