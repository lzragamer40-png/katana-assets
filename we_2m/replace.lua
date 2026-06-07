addEventHandler("onClientResourceStart", resourceRoot,
    function()
        local vehicleID = 582 -- ID dyal newsvan
        
        -- Chargement dyal l-Texture (.txd)
        local txd = engineLoadTXD("newsvan.txd")
        if txd then
            engineImportTXD(txd, vehicleID)
        else
            outputChatBox("Erreur: Matcharjash newsvan.txd", 255, 0, 0)
        end
        
        -- Chargement dyal l-Model (.dff)
        local dff = engineLoadDFF("newsvan.dff", vehicleID)
        if dff then
            engineReplaceModel(dff, vehicleID)
        else
            outputChatBox("Erreur: Matcharjash newsvan.dff", 255, 0, 0)
        end
    end
)