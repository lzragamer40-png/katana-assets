
local files = {
	{ "CPX.txd.pcrypt", 5403 },
	{ "CPX.dff.pcrypt", 5403 },
	{ "CPX.col.pcrypt", 5403 },
}


local cor = coroutine.create(function()
    for i = 1, #files do
        local file  = files[i][1]
        local model = files[i][2]

        pDecrypt(file, function(data)
            loadModel(file, data, model)
            engineSetModelLODDistance(5403, 500) --ID do objeto e a distância que ele irá carregar - distancia está como 500
        end)
        coroutine.yield()
    end

    files = nil
    collectgarbage()
end)

function loadModel(file, data, model)
    local ext = file:match("^.+(%..+)%..+$")

    if ext == ".dff" then
        engineReplaceModel(engineLoadDFF(data), model)
    elseif ext == ".txd" then
        engineImportTXD(engineLoadTXD(data), model)
    elseif ext == ".col" then
        engineReplaceCOL(engineLoadCOL(data), model)
    end

    coroutine.resume(cor)
end

coroutine.resume(cor)
