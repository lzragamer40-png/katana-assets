-- client.lua
local screenW, screenH = guiGetScreenSize()
local isPanelOpen = false

-- Di3ad dyal l-panel (Zwa9)
local pW, pH = 450, 250
local pX, pY = (screenW - pW) / 2, (screenH - pH) / 2

-- L-link dyal Discord
local discordLink = "https://discord.gg/rxHCPazE"

-- Variable dyal l-animation w l-Toast alert
local animProgress = 0
local toastAlpha = 0
local isCopied = false

-- 1. Render dyal l-panel bl-Lua
function drawF7Panel()
    if not isPanelOpen then return end

    -- Animation dyal l-fatch (Scale khfif mn l-wst)
    if animProgress < 1 then
        animProgress = animProgress + 0.1
        if animProgress > 1 then animProgress = 1 end
    end

    local currentW = pW * animProgress
    local currentH = pH * animProgress
    local currentX = (screenW - currentW) / 2
    local currentY = (screenH - currentH) / 2

    -- Khlfiya blurred f l-jnwby (Dark Overlay)
    dxDrawRectangle(0, 0, screenW, screenH, tocolor(0, 0, 0, 180), false)

    -- L-Card l-asliya dyal l-panel
    dxDrawRectangle(currentX, currentY, currentW, currentH, tocolor(15, 17, 22, 255), false)

    -- Border Line l-fo9ani bl-ZRE9 Neon
    dxDrawRectangle(currentX, currentY, currentW / 2, 4, tocolor(0, 123, 255, 255), false)
    -- Border Line l-fo9ani bl-7MER Neon
    dxDrawRectangle(currentX + (currentW / 2), currentY, currentW / 2, 4, tocolor(220, 53, 69, 255), false)

    -- I-la l-animation ba9i ma kmlatsh madish n-affichiw l-ktba
    if animProgress >= 1 then
        -- Title: KATANA ROLEPLAY
        dxDrawText("KATANA ROLEPLAY", currentX, currentY + 25, currentX + currentW, currentY + 60, tocolor(255, 255, 255, 255), 2.0, "default-bold", "center", "center")

        -- Subtitle
        dxDrawText("Cliquez sur le bouton pour copier le lien Discord", currentX, currentY + 65, currentX + currentW, currentY + 90, tocolor(150, 155, 165, 255), 1.1, "default", "center", "center")

        -- Link Box background
        dxDrawRectangle(currentX + 30, currentY + 110, currentW - 60, 40, tocolor(22, 25, 32, 255), false)
        -- Text dyal l-link bl-zre9
        dxDrawText(discordLink, currentX + 30, currentY + 110, currentX + currentW - 30, currentY + 150, tocolor(0, 123, 255, 255), 1.1, "default-bold", "center", "center")

        -- Button: COPIER LE LIEN (Bl-7mer neon)
        local btnX, btnY, btnW, btnH = currentX + 30, currentY + 175, currentW - 60, 45
        local btnColor = tocolor(220, 53, 69, 255)

        -- Hover effect: Ila l-souris fo9 l-button kay-rj3 zre9
        if isMouseInPosition(btnX, btnY, btnW, btnH) then
            btnColor = tocolor(0, 123, 255, 255)
        end
        dxDrawRectangle(btnX, btnY, btnW, btnH, btnColor, false)
        dxDrawText("COPIER LE LIEN", btnX, btnY, btnX + btnW, btnY + btnH, tocolor(255, 255, 255, 255), 1.2, "default-bold", "center", "center")

        -- Toast Alert animation (Lien copié avec succès!)
        if isCopied then
            if toastAlpha < 255 then toastAlpha = toastAlpha + 15 end
            dxDrawRectangle(currentX + 100, currentY + pH - 35, currentW - 200, 25, tocolor(40, 167, 69, toastAlpha), false)
            dxDrawText("LIEN COPIÉ AVEC SUCCÈS !", currentX + 100, currentY + pH - 35, currentX + currentW - 100, currentY + pH - 10, tocolor(255, 255, 255, toastAlpha), 1.0, "default-bold", "center", "center")
        else
            if toastAlpha > 0 then toastAlpha = toastAlpha - 15 end
        end
    end
end

-- 2. Clicks detection (Animation dyal l-cliquage + Copier)
addEventHandler("onClientClick", root, function(button, state)
    if not isPanelOpen or button ~= "left" or state ~= "down" then return end

    local btnX, btnY, btnW, btnH = pX + 30, pY + 175, pW - 60, 45
    if isMouseInPosition(btnX, btnY, btnW, btnH) then
        -- Copier l-link bsa7 l-Clipboard dyal Windows mn Lua direct!
        setClipboard(discordLink)
        
        -- Trigger dyal l-animation dyal l-toast
        isCopied = true
        playSoundFrontEnd(12) -- Sound effect khfif f l-game
        
        setTimer(function()
            isCopied = false
        end, 2000, 1)
    end
end)

-- 3. Open/Close panel b F7 aw Escape
function toggleF7Panel()
    isPanelOpen = not isPanelOpen
    animProgress = 0 -- Reset animation setup
    
    if isPanelOpen then
        addEventHandler("onClientRender", root, drawF7Panel)
        showCursor(true)
        guiSetInputMode("no_binds")
    else
        removeEventHandler("onClientRender", root, drawF7Panel)
        showCursor(false)
        guiSetInputMode("allow_binds")
        isCopied = false
    end
end
bindKey("f7", "down", toggleF7Panel)

-- Close panel mlli i-cliqua Esc
bindKey("escape", "down", function()
    if isPanelOpen then
        cancelEvent() -- Bach ga3ma t-7el lik l-menu dyal GTA asli
        toggleF7Panel()
    end
end)

-- Function Utility: Bach n-checkiw fin kayna l-souris exact
function isMouseInPosition(x, y, width, height)
    if not isCursorShowing() then return false end
    local sx, sy = getCursorPosition()
    local cx, cy = sx * screenW, sy * screenH
    return (cx >= x and cx <= x + width) and (cy >= y and cy <= y + height)
end