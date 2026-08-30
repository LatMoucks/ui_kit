local hyper = { "ctrl", "alt" }

hs.hotkey.bind(hyper, "R", function()
	hs.reload()
end)

local function bindApplicationHotkey(appBundleID, key)
	hs.hotkey.bind(hyper, key, function()
		hs.application.launchOrFocusByBundleID(appBundleID)
	end)
end

-- osascript -e 'id of app "Slack"'
local function bindApplications(keysAndApps)
	for appBundleID, key in pairs(keysAndApps) do
		bindApplicationHotkey(appBundleID, key)
	end
end

local appsToBind = {
	["org.alacritty"] = "t",
	["org.mozilla.firefox"] = "f",
	["com.apple.iphonesimulator"] = "s",
	["com.apple.systempreferences"] = "p",
	["com.1password.1password"] = "1",
	["com.google.Chrome"] = "w",

	["com.apple.iCal"] = "c",
	["com.apple.mail"] = "e",
	["com.apple.MobileSMS"] = "m",
	["com.apple.notes"] = "n",
	["com.apple.finder"] = "x",
	["com.apple.reminders"] = "r",

	["com.tinyspeck.slackmacgap"] = "v",
	["com.spotify.client"] = "a",
}

bindApplications(appsToBind)

hs.loadSpoon("ReloadConfiguration")
spoon.ReloadConfiguration:start()

-- hs.loadSpoon("EjectMenu")
-- spoon.EjectMenu.eject_on_lid_close = true
-- spoon.EjectMenu.eject_on_sleep = true
-- spoon.EjectMenu:start()

-- local TARGET_APP_NAME = "Alacritty"

-- local function frontIsTarget()
--   local app = hs.application.frontmostApplication()
--   return app and app:name() == TARGET_APP_NAME
-- end

-- local tap = hs.eventtap.new(
--   { hs.eventtap.event.types.keyDown, hs.eventtap.event.types.keyUp },
--   function(ev)
--     if not frontIsTarget() then return false end

--     -- Only rewrite on keyDown
--     if ev:getType() ~= hs.eventtap.event.types.keyDown then
--       return false
--     end

--     local flags = ev:getFlags()

--     if flags.cmd and not flags.ctrl then
--       local chars = ev:getCharacters(true)
--       if not chars then return false end

--       hs.eventtap.keyStroke({ "ctrl" }, chars, 0)
--       return true -- swallow original Command event
--     end

--     return false
--   end
-- )

-- tap:start()

local TARGET_APP_NAME = "Alacritty"
local NVIM_TITLE_PATTERN = "NVIM" -- match your titlestring

local function inNeovim()
  local app = hs.application.frontmostApplication()
  if not app or app:name() ~= TARGET_APP_NAME then return false end

  local win = hs.window.focusedWindow()
  local title = win and win:title() or ""
  return title:find(NVIM_TITLE_PATTERN) ~= nil
end

local tap = hs.eventtap.new(
  { hs.eventtap.event.types.keyDown, hs.eventtap.event.types.keyUp },
  function(ev)
    if not inNeovim() then return false end

    local flags = ev:getFlags()
    if not flags.cmd or flags.ctrl then
      return false
    end

    local newFlags = {}
    for k, v in pairs(flags) do newFlags[k] = v end
    newFlags.cmd = nil
    newFlags.ctrl = true

    local e2 = ev:copy()
    e2:setFlags(newFlags)
    e2:post()

    return true
  end
)

tap:start()