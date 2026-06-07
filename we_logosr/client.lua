function displayLoadedRes(res)
    if res == getThisResource() then
        -- Resource started
    end
end
addEventHandler("onResourceStart", root, displayLoadedRes)

local screenWidth, screenHeight = guiGetScreenSize()

local logo1 = dxCreateTexture("alberto_logo1.png")
local logo2 = dxCreateTexture("alberto_logo2.png")

local currentLogo = 1
local alpha = 0
local fadeIn = true
local switchTime = 1000 -- milliseconds
local lastSwitch = getTickCount()

local logoWidth, logoHeight = 100, 100

function renderLogos()
    local now = getTickCount()
    local elapsedTime = now - lastSwitch

    if fadeIn then
        alpha = (elapsedTime / switchTime) * 255
        if alpha >= 255 then
            alpha = 255
            fadeIn = false
            lastSwitch = now
        end
    else
        alpha = 255 - ((elapsedTime / switchTime) * 255)
        if alpha <= 0 then
            alpha = 0
            fadeIn = true
            currentLogo = (currentLogo == 1 and 2 or 1)
            lastSwitch = now
        end
    end

    -- Position: center top
    local x = (screenWidth - logoWidth) / 2
    local y = 20 -- space from top (change if needed)

    if currentLogo == 1 then
        dxDrawImage(
            x, y,
            logoWidth, logoHeight,
            logo1,
            0, 0, 0,
            tocolor(230, 230, 230, alpha)
        )
    else
        dxDrawImage(
            x, y,
            logoWidth, logoHeight,
            logo2,
            0, 0, 0,
            tocolor(230, 230, 220, alpha)
        )
    end
end

addEventHandler("onClientRender", root, renderLogos)
