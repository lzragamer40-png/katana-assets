
txd = engineLoadTXD ('MPG_A/MPG_WALL.txd') 
engineImportTXD (txd, 17515) 
dff = engineLoadDFF('MPG_A/MPG_WALL.dff', 17515) 
engineReplaceModel (dff, 17515)
col = engineLoadCOL ('MPG_A/MPG_WALL.col')
engineReplaceCOL (col, 17515)
engineSetModelLODDistance(17515,1000)
