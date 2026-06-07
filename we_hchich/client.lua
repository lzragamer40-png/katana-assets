local sx, sy = guiGetScreenSize()
local isProcessing = false
local startTime = 0
local duration = 15000 -- 15 segs

addEvent("ZN:StartDrugTimer", true)
addEventHandler("ZN:StartDrugTimer", root, function()
    isProcessing = true
    startTime = getTickCount()
    setElementFrozen(localPlayer, true) -- i-حبس l-player f blasto
    
    setTimer(function()
        isProcessing = false
        setElementFrozen(localPlayer, false)
    end, duration, 1)
end)

addEventHandler("onClientRender", root, function()
    if isProcessing then
        local now = getTickCount()
        local elapsed = now - startTime
        local progress = math.min(elapsed / duration, 1)
        
        -- Design dyal l-Barra
        local w, h = 300, 25
        local x, y = (sx - w) / 2, (sy + 200) / 2
        
        -- Background
        dxDrawRectangle(x, y, w, h, tocolor(0, 0, 0, 180))
        -- Progress (Khidra)
        dxDrawRectangle(x + 2, y + 2, (w - 4) * progress, h - 4, tocolor(0, 255, 0, 200))
        -- Text
        dxDrawText("work in progresse" .. math.floor(progress * 100) .. "%", x, y, x + w, y + h, tocolor(255, 255, 255, 255), 1.2, "default-bold", "center", "center")
    end
end)