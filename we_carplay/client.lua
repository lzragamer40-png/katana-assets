local screenW, screenH = guiGetScreenSize()
local isMenuOpen = false
local currentSounds = {}

-- Di3ad dyal l-Menu
local menuW, menuH = 500, 420
local menuX = (screenW - menuW) / 2
local menuY = (screenH - menuH) / 2

-- Input w Volume Data
local urlText = ""
local isInputActive = false
local currentVolume = 100 -- Default 100% (100m)
local isDraggingSlider = false

-- Radios w Mosi9a Maghribiya (Direct Streams & Links 100% Khedamin)
local marocSongs = {
    {name = "🔴 Hit Radio (Direct Live)", url = "https://hitradio-maroc.ice.infomaniak.ch/hitradio-maroc-128.mp3"},
    {name = "📻 Radio Mars (Sport/Music)", url = "https://radiomars.ice.infomaniak.ch/radiomars-128.mp3"},
    {name = "🎵 Chaabi Marocain Mix", url = "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3"}, -- T9der tbedel had l-links b ay direct .mp3 khrin
    {name = "🎵 Moroccan Rap Beat 2026", url = "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3"},
    {name = "🎵 Gnawa Chill Vibe", url = "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-3.mp3"},
    {name = "🎵 Rai Marocain OldSchool", url = "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-4.mp3"}
}

-- Function dyal l-Play
function playSelectedMusic(url)
    if not url or url == "" or url == "Paste direct audio link here..." then return end
    
    local vehicle = getPedOccupiedVehicle(localPlayer)
    -- Ghadi n-sifto l-volume lli t-khtar m3a l-amr (Volume 100 = Distance 100m)
    local maxDistance = currentVolume 
    local volumeValue = currentVolume / 100

    if vehicle then
        if getPedOccupiedVehicleSeat(localPlayer) == 0 then
            triggerServerEvent("onPlayerRequestRadio", localPlayer, "vehicle", vehicle, url, volumeValue, maxDistance)
        else
            outputChatBox("[Radio] #FF0000Khassk tkon blast chefur bach tbedel l-radio!", 255, 255, 255, true)
        end
    else
        triggerServerEvent("onPlayerRequestRadio", localPlayer, "object", nil, url, volumeValue, maxDistance)
    end
    toggleRadioMenu()
end

-- Function bach t-7bess l-Radio (OFF)
function stopRadio()
    local vehicle = getPedOccupiedVehicle(localPlayer)
    if vehicle then
        if getPedOccupiedVehicleSeat(localPlayer) == 0 then
            triggerServerEvent("onPlayerStopRadio", localPlayer, "vehicle", vehicle)
        else
            outputChatBox("[Radio] #FF0000Khassk tkon blast chefur bach t-tfi l-radio!", 255, 255, 255, true)
        end
    else
        triggerServerEvent("onPlayerStopRadio", localPlayer, "object")
    end
    toggleRadioMenu()
end

-- Render dyal Dx UI
function drawRadioMenu()
    if not isMenuOpen then return end
    
    -- Background
    dxDrawRectangle(menuX, menuY, menuW, menuH, tocolor(20, 20, 20, 240))
    -- Header (7mer)
    dxDrawRectangle(menuX, menuY, menuW, 45, tocolor(200, 30, 30, 255))
    dxDrawText("KATANA ADVANCED RADIO", menuX, menuY, menuX + menuW, menuY + 45, tocolor(255, 255, 255, 255), 1.3, "default-bold", "center", "center")
    
    -- Input Label
    dxDrawText("Custom Audio Link:", menuX + 20, menuY + 60, menuX + menuW, menuY + 80, tocolor(255, 255, 255, 255), 1.0, "default-bold")
    
    -- Input Box (Byed)
    local inputBorderColor = isInputActive and tocolor(200, 30, 30, 255) or tocolor(200, 200, 200, 255)
    dxDrawRectangle(menuX + 20, menuY + 80, 260, 35, tocolor(255, 255, 255, 255))
    dxDrawRectangle(menuX + 18, menuY + 80, 2, 35, inputBorderColor)
    
    local displayText = urlText == "" and "Paste direct audio link here..." or urlText
    local displayColor = urlText == "" and tocolor(150, 150, 150, 255) or tocolor(0, 0, 0, 255)
    dxDrawText(displayText, menuX + 25, menuY + 80, menuX + 275, menuY + 115, displayColor, 1.0, "default", "left", "center", true)
    
    -- Button PLAY (7mer)
    dxDrawRectangle(menuX + 290, menuY + 80, 85, 35, tocolor(200, 30, 30, 255))
    dxDrawText("PLAY", menuX + 290, menuY + 80, menuX + 375, menuY + 115, tocolor(255, 255, 255, 255), 1.0, "default-bold", "center", "center")
    
    -- Button OFF RADIO (K7el/7mer font, clear style)
    dxDrawRectangle(menuX + 385, menuY + 80, 95, 35, tocolor(40, 40, 40, 255))
    dxDrawRectangle(menuX + 385, menuY + 112, 95, 3, tocolor(200, 30, 30, 255)) -- Line ltht f l-button
    dxDrawText("OFF RADIO", menuX + 385, menuY + 80, menuX + 480, menuY + 115, tocolor(255, 70, 70, 255), 0.9, "default-bold", "center", "center")
    
    -- Separator
    dxDrawRectangle(menuX + 20, menuY + 130, menuW - 40, 2, tocolor(50, 50, 50, 255))
    
    -- LEFT SIDE: Playlist
    dxDrawText("Moroccan Radio Station / Music:", menuX + 20, menuY + 140, menuX + 330, menuY + 160, tocolor(255, 255, 255, 255), 1.0, "default-bold")
    for i, song in ipairs(marocSongs) do
        local itemY = menuY + 165 + ((i - 1) * 38)
        dxDrawRectangle(menuX + 20, itemY, 310, 32, tocolor(255, 255, 255, 15))
        dxDrawText(song.name, menuX + 28, itemY, menuX + 250, itemY + 32, tocolor(255, 255, 255, 255), 0.9, "default", "left", "center", true)
        
        -- Play button for item
        dxDrawRectangle(menuX + 260, itemY + 4, 65, 24, tocolor(200, 30, 30, 255))
        dxDrawText("Listen", menuX + 260, itemY + 4, menuX + 325, itemY + 28, tocolor(255, 255, 255, 255), 0.85, "default-bold", "center", "center")
    end
    
    -- RIGHT SIDE: Slider dyal Volume & Range
    local sliderX = menuX + 360
    local sliderY = menuY + 180
    local sliderW = 110
    local sliderH = 10
    
    dxDrawText("Volume & Distance", menuX + 350, menuY + 140, menuX + menuW, menuY + 160, tocolor(255, 255, 255, 255), 1.0, "default-bold", "center")
    
    -- Background dyal l-bar
    dxDrawRectangle(sliderX, sliderY, sliderW, sliderH, tocolor(60, 60, 60, 255))
    -- Progress dyal l-bar (7mer m3mra ela 7sab ch7al khtar f volume)
    local progressW = (currentVolume / 100) * sliderW
    dxDrawRectangle(sliderX, sliderY, progressW, sliderH, tocolor(200, 30, 30, 255))
    
    -- Circle/Indicator dyal l-slider (Byed)
    local indicatorX = sliderX + progressW - 5
    dxDrawRectangle(indicatorX, sliderY - 4, 10, 18, tocolor(255, 255, 255, 255))
    
    -- Displaying Values (Volume % w Distance f nefss l-w9t)
    dxDrawText("Vol: "..currentVolume.." %", menuX + 350, menuY + 205, menuX + menuW, menuY + 225, tocolor(255, 255, 255, 255), 1.0, "default", "center")
    dxDrawText("Range: "..currentVolume.." Meters", menuX + 350, menuY + 225, menuX + menuW, menuY + 245, tocolor(220, 220, 220, 255), 0.9, "default", "center")
    
    -- Info box ltht f l-jnb
    dxDrawRectangle(menuX + 350, menuY + 265, 130, 75, tocolor(255, 255, 255, 10))
    dxDrawText("Info:\n100 Vol = 100 Meters\n50 Vol = 50 Meters\nMax Range is 100m", menuX + 355, menuY + 270, menuX + 475, menuY + 335, tocolor(180, 180, 180, 255), 0.85, "default")

    -- Dragging l-slider handler
    if isDraggingSlider and getKeyState("mouse1") then
        local mx, my = getCursorPosition()
        mx, my = mx * screenW, my * screenH
        local relativeX = mx - sliderX
        if relativeX < 0 then relativeX = 0 end
        if relativeX > sliderW then relativeX = sliderW end
        currentVolume = math.floor((relativeX / sliderW) * 100)
    elseif isDraggingSlider and not getKeyState("mouse1") then
        isDraggingSlider = false
    end
end

-- Click handler
addEventHandler("onClientClick", root, function(button, state, cx, cy)
    if not isMenuOpen or button ~= "left" then return end
    
    if state == "down" then
        -- Click f input box
        if cx >= menuX + 20 and cx <= menuX + 280 and cy >= menuY + 80 and cy <= menuY + 115 then
            isInputActive = true
        else
            isInputActive = false
        end
        
        -- Click f PLAY
        if cx >= menuX + 290 and cx <= menuX + 375 and cy >= menuY + 80 and cy <= menuY + 115 then
            playSelectedMusic(urlText)
        end
        
        -- Click f OFF RADIO
        if cx >= menuX + 385 and cx <= menuX + 480 and cy >= menuY + 80 and cy <= menuY + 115 then
            stopRadio()
        end
        
        -- Click f l-playlist
        for i, song in ipairs(marocSongs) do
            local itemY = menuY + 165 + ((i - 1) * 38)
            if cx >= menuX + 260 and cx <= menuX + 325 and cy >= itemY + 4 and cy <= itemY + 28 then
                playSelectedMusic(song.url)
            end
        end
        
        -- Click inside l-Slider area bach ybda y-draggi
        if cx >= menuX + 355 and cx <= menuX + 475 and cy >= menuY + 170 and cy <= menuY + 200 then
            isDraggingSlider = true
        end
    elseif state == "up" then
        isDraggingSlider = false
    end
end)

-- Keyboard Input typing
addEventHandler("onClientCharacter", root, function(character)
    if isMenuOpen and isInputActive then
        if #urlText < 200 then urlText = urlText .. character end
    end
end)

addEventHandler("onClientKey", root, function(button, press)
    if isMenuOpen and isInputActive and press then
        if button == "backspace" then urlText = string.sub(urlText, 1, #urlText - 1) end
    end
end)

-- Toggling Menu
function toggleRadioMenu()
    local vehicle = getPedOccupiedVehicle(localPlayer)
    if vehicle and getPedOccupiedVehicleSeat(localPlayer) ~= 0 then return end

    if isMenuOpen then
        removeEventHandler("onClientRender", root, drawRadioMenu)
        showCursor(false)
        isMenuOpen = false
        isInputActive = false
        isDraggingSlider = false
    else
        addEventHandler("onClientRender", root, drawRadioMenu)
        showCursor(true)
        isMenuOpen = true
    end
end

bindKey("u", "down", function()
    if getPedOccupiedVehicle(localPlayer) then toggleRadioMenu() end
end)

addCommandHandler("music", function()
    if not getPedOccupiedVehicle(localPlayer) then toggleRadioMenu() end
end)

-- Sync 3D Sounds Event
addEvent("syncRadioSound", true)
addEventHandler("syncRadioSound", root, function(type, element, url, vol, dist)
    if currentSounds[element] and isElement(currentSounds[element]) then
        destroyElement(currentSounds[element])
    end
    
    local x, y, z = getElementPosition(element)
    local sound = playSound3D(url, x, y, z)
    
    if sound then
        setSoundMaxDistance(sound, dist) -- 50 Vol = 50 Meters / 100 Vol = 100 Meters
        setSoundVolume(sound, vol)       -- Volume level percentage
        if type == "vehicle" then
            attachElements(sound, element)
        end
        currentSounds[element] = sound
    end
end)

-- Client Stop Radio Event
addEvent("syncStopRadio", true)
addEventHandler("syncStopRadio", root, function(element)
    if currentSounds[element] and isElement(currentSounds[element]) then
        destroyElement(currentSounds[element])
        currentSounds[element] = nil
    end
end)

addEventHandler("onClientElementDestroy", root, function()
    if currentSounds[src] then
        if isElement(currentSounds[src]) then destroyElement(currentSounds[src]) end
        currentSounds[src] = nil
    end
end)