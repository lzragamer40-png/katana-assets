txd = engineLoadTXD("1899.txd", 1899 )
engineImportTXD(txd, 1899)
dff = engineLoadDFF("1899.dff", 1899 )
engineReplaceModel(dff, 1899)
col = engineLoadCOL ( "1899.col" )
engineReplaceCOL ( col, 1899 )
engineSetModelLODDistance(1899, 1000) --ID do objeto e a distância que ele irá carregar - distancia está como 500

createObject(1899,1758.080078125,-2562.4345703125,1560.3184814453)