addEventHandler("onClientResourceStart", resourceRoot,
    function()
        -- Chargi o replace l-Texture (.txd)
        local txd = engineLoadTXD("bat.txd")
        engineImportTXD(txd, 339) -- 339 huwa l-ID dyal l-Katana

        -- Chargi o replace l-Model 3D (.dff)
        local dff = engineLoadDFF("bat.dff", 339)
        engineReplaceModel(dff, 339)
    end
)