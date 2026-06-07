txd = engineLoadTXD ( "MTASAMODS.txd" )
engineImportTXD ( txd, 8832 ) 
col = engineLoadCOL ( "MTASAMODS.col" ) 
engineReplaceCOL ( col, 8832 ) 
dff = engineLoadDFF ( "MTASAMODS.dff", 0 ) 
engineReplaceModel ( dff, 8832,true ) 
setOcclusionsEnabled( false )

createObject(8832,763.111328125,-1067.9150390625,807.07104492188)