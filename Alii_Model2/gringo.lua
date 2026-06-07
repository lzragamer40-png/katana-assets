--[[
    https://discord.gg/174rp
    gringol#0174
]]

local models = { 
    [1880] = {
        TXD = "texture.txd";
        COL = "interior.col";
        DFF = "interior.dff";
    };
    [6053] = {
        TXD = "";
        COL = "exterior.col";
        DFF = "exterior.dff";
        ModelDistance = 500;
    };
    --[5661] = {
    --    RemoveModel = {
    --        RadiusModel = 1;
    --        PositionModel = {0, 0, 0};
    --        InteriorModel = 0;
    --    };
    --};
}

local txd = { }
local col = { }
local dff = { }

addEventHandler('onClientResourceStart', resourceRoot, function () 
    for i in pairs (models) do
        if models[i].TXD then
            txd[i] = engineLoadTXD (models[i].TXD)
            engineImportTXD (txd[i], i)
        end
        if models[i].COL then
            col[i] = engineLoadCOL (models[i].COL)
            engineReplaceCOL (col[i], i)
        end
        if models[i].DFF then
            dff[i] = engineLoadDFF (models[i].DFF)
            engineReplaceModel (dff[i], i)
        end
        if models[i].ModelDistance then
            engineSetModelLODDistance (i, models[i].ModelDistance)
        end
        if models[i].RemoveModel then
            removeWorldModel(i, models[i].RemoveModel.RadiusModel, models[i].RemoveModel.PositionModel[1], models[i].RemoveModel.PositionModel[2], models[i].RemoveModel.PositionModel[3], models[i].RemoveModel.InteriorModel)
        end
    end
end)