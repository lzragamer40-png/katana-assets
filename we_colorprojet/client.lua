-- Configuration & Dimensions
local screenW, screenH = guiGetScreenSize()
local relW, relH = (screenW / 1920), (screenH / 1080)

local isGUIVisible = false
local currentTab = "prepar" -- prepar, colors, super_cars
local subTab = "polly" -- polly, hard, extreme (for super cars)

-- Colors Template (Red & Blue theme)
local colorBg = tocolor(15, 15, 20, 240)
local colorHeader = tocolor(200, 30, 30, 255) -- Red
local colorAccent = tocolor(30, 100, 200, 255) -- Blue
local colorText = tocolor(255, 255, 255, 255)
local colorBtn = tocolor(25, 25, 35, 255)
local colorBtnHover = tocolor(40, 40, 60, 255)

-- 30 Colors Palette (RGB)
local colorsPalette = {
    {255,0,0}, {0,255,0}, {0,0,255}, {255,255,0}, {255,0,255}, {0,255,255},
    {255,128,0}, {128,0,255}, {0,255,128}, {255,0,128}, {128,255,0}, {0,128,255},
    {255,255,255}, {0,0,0}, {50,50,50}, {150,150,150}, {100,20,20}, {20,100,20},
    {20,20,100}, {150,100,50}, {50,150,100}, {100,50,150}, {200,200,100}, {100,200,200},
    {200,100,200}, {80,40,0}, {255,182,193}, {220,20,60}, {0,139,139}, {218,165,32}
}

-- Target Marker Details
local markerX, markerY, markerZ = 1543.716796875, -1272.4208984375, 17.405948638916
local camX, camY, camZ = 1537.748046875, -1276.9931640625, 17.962923049927
local customMarker = createMarker(markerX, markerY, markerZ - 1, "cylinder", 4.0, 200, 30, 30, 150)

-- Original vehicle state for reset/cancel
local originalState = {}

-- Utility: Cursor check
function isCursorOverArea(x, y, w, h)
    if not isCursorShowing() then return false end
    local mx, my = getCursorPosition()
    mx, my = mx * screenW, my * screenH
    return (mx >= x and mx <= x + w and my >= y and my <= y + h)
end

-- Camera control & Zoom helper
function updateCameraZoom(part)
    if not isGUIVisible then return end
    local veh = getPedOccupiedVehicle(localPlayer)
    if not veh then return end
    local vx, vy, vz = getElementPosition(veh)
    
    if part == "capo" then
        setCameraMatrix(vx, vy + 4, vz + 1.5, vx, vy, vz + 0.5)
    elseif part == "cofre" then
        setCameraMatrix(vx, vy - 4, vz + 1.5, vx, vy, vz + 0.5)
    elseif part == "doors" then
        setCameraMatrix(vx - 4, vy, vz + 0.5, vx, vy, vz)
    elseif part == "rwayda" then
        setCameraMatrix(vx - 2.5, vy + 1, vz - 0.2, vx, vy, vz - 0.5)
    else
        -- Default Matrix given by user
        setCameraMatrix(camX, camY, camZ, vx, vy, vz)
    end
end

-- Hover Part Detection (Simulated via mouse screen position split for performance)
function detectHoveredCarPart()
    if not isCursorShowing() then return "carcase" end
    local mx, my = getCursorPosition()
    mx, my = mx * screenW, my * screenH
    
    -- When looking at the center preview area (1920x1080 context)
    if mx > 400 * relW and mx < 1520 * relW and my > 100 * relH and my < 900 * relH then
        if my < 350 * relH then return "capo"
        elseif my > 650 * relH then return "cofre"
        elseif mx < 800 * relW then return "doors"
        elseif my > 550 * relH and mx > 1100 * relW then return "rwayda"
        else return "carcase" end
    end
    return "carcase"
end

-- Render GUI
function drawKatanaCustomGUI()
    if not isGUIVisible then return end
    
    -- Main background (Dimming the sides, leaving the center crisp for the car preview)
    dxDrawRectangle(0, 0, 400 * relW, screenH, colorBg) -- Left Panel
    dxDrawRectangle(1520 * relW, 0, 400 * relW, screenH, colorBg) -- Right Panel
    dxDrawRectangle(400 * relW, 0, 1120 * relW, 80 * relH, colorBg) -- Top Bar
    dxDrawRectangle(400 * relW, 950 * relH, 1120 * relW, 130 * relH, colorBg) -- Bottom Bar

    -- Headers & Styling
    dxDrawText("KATANA CUSTOM SYSTEM", 20 * relW, 20 * relH, 380 * relW, 60 * relH, colorHeader, 2.0 * relH, "default-bold", "center", "center")
    dxDrawLine(0, 75 * relH, 1920 * relW, 75 * relH, colorAccent, 3)

    -- Tabs Navigation (Left Side)
    local tabs = { {id="prepar", name="KATANA PREPAR"}, {id="colors", name="KATANA COLOR"}, {id="super_cars", name="KATANA SUPER CARS"} }
    for i, tab in ipairs(tabs) do
        local btnY = (120 + (i-1) * 70) * relH
        local isHover = isCursorOverArea(20 * relW, btnY, 360 * relW, 50 * relH)
        local bg = (currentTab == tab.id) and colorAccent or (isHover and colorBtnHover or colorBtn)
        dxDrawRectangle(20 * relW, btnY, 360 * relW, 50 * relH, bg)
        dxDrawText(tab.name, 20 * relW, btnY, 380 * relW, btnY + 50 * relH, colorText, 1.2 * relH, "default-bold", "center", "center")
    end

    --------------------------------------------
    -- TAB 1: PREPARATION
    --------------------------------------------
    if currentTab == "prepar" then
        local preps = { {name="SIMPLE PREPARE", cost="50,000 DH"}, {name="MEDIUM PREPARE", cost="100,000 DH"}, {name="EXTREME PREPARE", cost="250,000 DH"} }
        for i, p in ipairs(preps) do
            local btnY = (400 + (i-1) * 100) * relH
            local isHover = isCursorOverArea(20 * relW, btnY, 360 * relW, 70 * relH)
            dxDrawRectangle(20 * relW, btnY, 360 * relW, 70 * relH, isHover and colorBtnHover or colorBtn)
            dxDrawText(p.name, 20 * relW, btnY + 10 * relH, 380 * relW, btnY + 40 * relH, colorHeader, 1.1 * relH, "default-bold", "center")
            dxDrawText("Cost: "..p.cost, 20 * relW, btnY + 40 * relH, 380 * relW, btnY + 70 * relH, colorText, 1.0 * relH, "default", "center")
        end

    --------------------------------------------
    -- TAB 2: KATANA COLOR (30 Colors Grid)
    --------------------------------------------
    elseif currentTab == "colors" then
        dxDrawText("Select Body Color (Preview Only)", 20 * relW, 350 * relH, 380 * relW, 380 * relH, colorText, 1.1 * relH, "default-bold", "center")
        local startX, startY = 30 * relW, 390 * relH
        for i, c in ipairs(colorsPalette) do
            local row = math.floor((i-1) / 5)
            local col = (i-1) % 5
            local x = startX + col * 70 * relW
            local y = startY + row * 60 * relH
            local isHover = isCursorOverArea(x, y, 60 * relW, 50 * relH)
            
            dxDrawRectangle(x, y, 60 * relW, 50 * relH, tocolor(c[1], c[2], c[3], 255))
            if isHover then
                dxDrawRectangle(x - 2, y - 2, 64 * relW, 54 * relH, tocolor(255, 255, 255, 150), true)
            end
        end

    --------------------------------------------
    -- TAB 3: SUPER CARS (Upgrades)
    --------------------------------------------
    elseif currentTab == "super_cars" then
        -- Sub-tabs headers (Polly, Hard, Extreme)
        local subTabs = { {id="polly", name="POLLY UPGRADE"}, {id="hard", name="HARD UPGRADE"}, {id="extreme", name="EXTREME UPGRADE"} }
        for i, st in ipairs(subTabs) do
            local btnX = (1540 + (i-1)*0) * relW -- Stacked on right panel
            local btnY = (100 + (i-1) * 60) * relH
            local isHover = isCursorOverArea(1540 * relW, btnY, 360 * relW, 45 * relH)
            local bg = (subTab == st.id) and colorAccent or (isHover and colorBtnHover or colorBtn)
            dxDrawRectangle(1540 * relW, btnY, 360 * relW, 45 * relH, bg)
            dxDrawText(st.name, 1540 * relW, btnY, 1900 * relW, btnY + 45 * relH, colorText, 1.0 * relH, "default-bold", "center", "center")
        end

        -- Sub-tab content rendering logic
        if subTab == "polly" or subTab == "hard" or subTab == "extreme" then
            -- Features based on levels requested
            dxDrawText("Upgrades Matrix (FREE)", 1540 * relW, 300 * relH, 1900 * relW, 330 * relH, colorHeader, 1.2 * relH, "default-bold", "center")
            
            -- Render 30 Colors Grid dynamically inside right menu for Light/Window/Neon/Custom Paint
            local partHovered = detectHoveredCarPart()
            if subTab == "extreme" then
                dxDrawText("Hover over part & Click color:\nActive Part: " .. string.upper(partHovered), 1540 * relW, 330 * relH, 1900 * relW, 380 * relH, colorText, 1.0 * relH, "default", "center")
                updateCameraZoom(partHovered)
            end

            -- Interactive sliders/buttons for suspension height (Hard Upgrade feature)
            if subTab == "hard" or subTab == "extreme" then
                dxDrawRectangle(1540 * relW, 390 * relH, 175 * relW, 40 * relH, colorBtn)
                dxDrawText("Suspension +50cm", 1540 * relW, 390 * relH, 1715 * relW, 430 * relH, colorText, 0.9 * relH, "default-bold", "center", "center")
                
                dxDrawRectangle(1725 * relW, 390 * relH, 175 * relW, 40 * relH, colorBtn)
                dxDrawText("Suspension 10cm", 1725 * relW, 390 * relH, 1900 * relW, 430 * relH, colorText, 0.9 * relH, "default-bold", "center", "center")
            end

            -- Color palette selector for Neon, Windows, Lights
            local gX, gY = 1540 * relW, 460 * relH
            for i, c in ipairs(colorsPalette) do
                local row = math.floor((i-1) / 5)
                local col = (i-1) % 5
                local x = gX + col * 72 * relW
                local y = gY + row * 55 * relH
                dxDrawRectangle(x, y, 65 * relW, 45 * relH, tocolor(c[1], c[2], c[3], 255))
            end
        end
    end

    -- Bottom Management Buttons (Save, Reinitialise, Cancel)
    local bBtns = { {id="save", name="SAVE CHANGES", x=500}, {id="reinit", name="REINITIALISE", x=850}, {id="cancel", name="CANCEL", x=1200} }
    for _, btn in ipairs(bBtns) do
        local bx = btn.x * relW
        local by = 990 * relH
        local isHover = isCursorOverArea(bx, by, 250 * relW, 50 * relH)
        dxDrawRectangle(bx, by, 250 * relW, 50 * relH, isHover and colorHeader or colorBtn)
        dxDrawText(btn.name, bx, by, bx + 250 * relW, by + 50 * relH, colorText, 1.1 * relH, "default-bold", "center", "center")
    end
end

-- Open Custom GUI on Bind "I" inside Marker
bindKey("i", "down", function()
    local veh = getPedOccupiedVehicle(localPlayer)
    if not veh then return end
    if not isElementWithinMarker(veh, customMarker) then return end

    if not isGUIVisible then
        isGUIVisible = true
        showCursor(true)
        addEventHandler("onClientRender", root, drawKatanaCustomGUI)
        
        -- Capture original vehicle look for Reinitialise/Cancel
        local r, g, b = getVehicleColor(veh, true)
        originalState = {r=r, g=g, b=b, neon={getVehicleNeonColor(veh)}, wheelColor={getVehicleColor(veh, true)}}
        
        local vx, vy, vz = getElementPosition(veh)
        setCameraMatrix(camX, camY, camZ, vx, vy, vz)
    end
end)

-- Click Handlers
addEventHandler("onClientClick", root, function(button, state)
    if not isGUIVisible or state ~= "down" or button ~= "left" then return end
    local veh = getPedOccupiedVehicle(localPlayer)
    if not veh then return end

    -- Left tab switching
    for i, tabId in ipairs({"prepar", "colors", "super_cars"}) do
        if isCursorOverArea(20 * relW, (120 + (i-1) * 70) * relH, 360 * relW, 50 * relH) then
            currentTab = tabId
            return
        end
    end

    -- Bottom management triggers
    if isCursorOverArea(500 * relW, 990 * relH, 250 * relW, 50 * relH) then -- SAVE
        local r, g, b = getVehicleColor(veh, true)
        triggerServerEvent("onKatanaSaveModifications", localPlayer, veh, {r, g, b})
        closeKatanaSystem()
    elseif isCursorOverArea(850 * relW, 990 * relH, 250 * relW, 50 * relH) then -- REINITIALISE
        setVehicleColor(veh, originalState.r, originalState.g, originalState.b)
        setVehicleHeadlightColor(veh, 255, 255, 255)
    elseif isCursorOverArea(1200 * relW, 990 * relH, 250 * relW, 50 * relH) then -- CANCEL
        setVehicleColor(veh, originalState.r, originalState.g, originalState.b)
        closeKatanaSystem()
    end

    -- Tab 1 Logic: Preparation costs trigger server
    if currentTab == "prepar" then
        local preps = { {type="simple", cost=50000}, {type="medium", cost=100000}, {type="extreme", cost=250000} }
        for i, p in ipairs(preps) do
            if isCursorOverArea(20 * relW, (400 + (i-1) * 100) * relH, 360 * relW, 70 * relH) then
                triggerServerEvent("onKatanaPurchasePrep", localPlayer, p.type, p.cost)
                return
            end
        end
    end

    -- Tab 2 Logic: Body Color Grid Click (Local Preview Only)
    if currentTab == "colors" then
        local startX, startY = 30 * relW, 390 * relH
        for i, c in ipairs(colorsPalette) do
            local row = math.floor((i-1) / 5)
            local col = (i-1) % 5
            if isCursorOverArea(startX + col * 70 * relW, startY + row * 60 * relH, 60 * relW, 50 * relH) then
                setVehicleColor(veh, c[1], c[2], c[3]) -- Visual local script feedback
                return
            end
        end
    end

    -- Tab 3 Logic: Super Cars Navigation & Interactions
    if currentTab == "super_cars" then
        for i, stId in ipairs({"polly", "hard", "extreme"}) do
            if isCursorOverArea(1540 * relW, (100 + (i-1) * 60) * relH, 360 * relW, 45 * relH) then
                subTab = stId
                return
            end
        end

        -- Hard upgrade suspension toggles
        if subTab == "hard" or subTab == "extreme" then
            if isCursorOverArea(1540 * relW, 390 * relH, 175 * relW, 40 * relH) then
                triggerServerEvent("onKatanaSuspensionChange", localPlayer, veh, 0.5) -- High
            elseif isCursorOverArea(1725 * relW, 390 * relH, 175 * relW, 40 * relH) then
                triggerServerEvent("onKatanaSuspensionChange", localPlayer, veh, -0.1) -- Slammed/Low
            end
        end

        -- Extreme custom body parts paint selection click
        if subTab == "extreme" then
            local part = detectHoveredCarPart()
            local gX, gY = 1540 * relW, 460 * relH
            for i, c in ipairs(colorsPalette) do
                local row = math.floor((i-1) / 5)
                local col = (i-1) % 5
                if isCursorOverArea(gX + col * 72 * relW, gY + row * 55 * relH, 65 * relW, 45 * relH) then
                    -- Client preview according to hovered surface split zone
                    if part == "capo" then
                        setVehicleColor(veh, c[1], c[2], c[3], 0, 0, 0)
                    elseif part == "cofre" then
                        setVehicleColor(veh, 0, 0, 0, c[1], c[2], c[3])
                    else
                        setVehicleColor(veh, c[1], c[2], c[3])
                    end
                end
            end
        end
    end
end)

function closeKatanaSystem()
    isGUIVisible = false
    showCursor(false)
    setCameraTarget(localPlayer)
    removeEventHandler("onClientRender", root, drawKatanaCustomGUI)
end