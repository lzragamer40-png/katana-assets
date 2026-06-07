local screenW, screenH = guiGetScreenSize()
local panelWindow = nil
local announceBrowser = nil
local isAnnounceShowing = false
local announceTimer = nil

-- Request panel open from server to check serial
function requestPanel()
    triggerServerEvent("onRequestOpenPanel", localPlayer)
end
addCommandHandler("PIKA", requestPanel)

-- Actually open the panel
addEvent("onClientOpenPanel", true)
addEventHandler("onClientOpenPanel", root, function()
    if panelWindow then
        local state = not guiGetVisible(panelWindow)
        guiSetVisible(panelWindow, state)
        showCursor(state)
        guiSetInputEnabled(state)
        -- Give focus to browser when opening to prevent input lag
        if state then focusBrowser(guiGetBrowser(panelWindow)) end
    end
end)

-- Fix: Listen for clicks to ensure browser keeps focus
addEventHandler("onClientClick", root, function(button, state)
    if state == "down" and panelWindow and guiGetVisible(panelWindow) then
        focusBrowser(guiGetBrowser(panelWindow))
    end
end)

-- Close panel from JS
addEvent("closeAnnouncePanel", true)
addEventHandler("closeAnnouncePanel", root, function()
    if panelWindow then
        guiSetVisible(panelWindow, false)
        showCursor(false)
        guiSetInputEnabled(false)
    end
end)

-- Send announce from JS
addEvent("sendAnnounceData", true)
addEventHandler("sendAnnounceData", root, function(title, desc, time, color)
    triggerServerEvent("onPlayerRequestAnnounce", localPlayer, title, desc, tonumber(time), color)
    if panelWindow then
        guiSetVisible(panelWindow, false)
        showCursor(false)
        guiSetInputEnabled(false)
    end
end)

-- Preload the panel browser to eliminate delay
addEventHandler("onClientResourceStart", resourceRoot, function()
    -- Load announce browser
    announceBrowser = createBrowser(screenW, screenH, true, true)
    addEventHandler("onClientBrowserCreated", announceBrowser, function()
        loadBrowserURL(announceBrowser, "http://mta/local/html/announce.html")
    end)

    -- Preload panel browser
    local width, height = 400, 420
    local x = (screenW - width) / 2
    local y = (screenH - height) / 2

    panelWindow = guiCreateBrowser(x, y, width, height, true, true, false)
    local theBrowser = guiGetBrowser(panelWindow)
    
    addEventHandler("onClientBrowserCreated", theBrowser, function()
        loadBrowserURL(theBrowser, "http://mta/local/html/panel.html")
    end)

    -- Hide it initially
    guiSetVisible(panelWindow, false)
end)

addEventHandler("onClientRender", root, function()
    if announceBrowser and isAnnounceShowing then
        dxDrawImage(0, 0, screenW, screenH, announceBrowser, 0, 0, 0, tocolor(255, 255, 255, 255), true)
    end
end)

addEvent("onClientReceiveAnnounce", true)
addEventHandler("onClientReceiveAnnounce", root, function(title, desc, time, hexColor)
    if announceBrowser then
        -- Escape strings to prevent JS errors
        local safeTitle = title:gsub("'", "\\'"):gsub('"', '\\"')
        local safeDesc = desc:gsub("'", "\\'"):gsub('"', '\\"')
        executeBrowserJavascript(announceBrowser, string.format("showAnnounce('%s', '%s', %d, '%s')", safeTitle, safeDesc, time, hexColor))
        
        isAnnounceShowing = true
        if isTimer(announceTimer) then killTimer(announceTimer) end
        -- Zdt chwiya dyal w9t (1s) 3la 9bl animation dyal hbot
        announceTimer = setTimer(function()
            isAnnounceShowing = false
        end, (time + 1) * 1000, 1)
    end
    
    -- Play the custom sound if it exists, otherwise play default MTA sound
    -- Check if the file is loaded in the game
    if fileExists("song/claya.mp3") then
        local sound = playSound("song/claya.mp3")
        setSoundVolume(sound, 1.0)
    end
end)