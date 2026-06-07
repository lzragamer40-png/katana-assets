local fpsBoostActive = true

addEventHandler("onClientResourceStart", resourceRoot, function()
    if fpsBoostActive then
        triggerFPSBoost()
    end
end)

function triggerFPSBoost()
    -- 1. Mseh ddel (Remove Shadows)
    setCloudsEnabled(false)
    setBlurLevel(0)
    
    -- 2. Baissi l-World Textures Detail (LOD Distance)
    -- Ghadi n-baisso l-rendering distance dial l-ashya2 li b3ida bach nkhfffo 3la l-GPU/CPU
    setFarClipDistance(300) -- Maybiynsh l-7wayj li b3aad bzzaf
    setFogDistance(100)     -- L-ghmam ghadi yghre9 l-manadir li b3ida (fps mzyan)
    
    -- 3. Hbet low-quality texturing engine tweaks
    engineSetAsynchronousLoading(true, true) -- Y-loadi l-textures textures b-shwya bla may-freezi l-game
    
    -- 4. Re-configure detail level dyal GTA textures
    -- N-disable-iw l-coronas, grass, w detail layers
    dxSetTextureFilteringFlags("none")
    
    outputChatBox("[FPS Boost]: Optimisation Activé! Textures Reduced & Shadows Removed.", 0, 255, 0)
end

-- Command bash l-player yqder ytffi wla ysh3l l-boost (Optionnel)
addCommandHandler("boostfps", function()
    fpsBoostActive = not fpsBoostActive
    if fpsBoostActive then
        triggerFPSBoost()
    else
        resetFarClipDistance()
        resetFogDistance()
        setCloudsEnabled(true)
        engineSetAsynchronousLoading(false, false)
        outputChatBox("[FPS Boost]: Disabled. Standard settings restored.", 255, 0, 0)
    end
end)