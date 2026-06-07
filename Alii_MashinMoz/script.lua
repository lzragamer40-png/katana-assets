-- Generated using GM2MC ( GTA:SA Models To MTA:SA Converter ) by SoRa

addEventHandler('onClientResourceStart',resourceRoot,function () 
txd = engineLoadTXD( 'elegy.txd' ) 
engineImportTXD( txd, 512 ) 
dff = engineLoadDFF('elegy.dff', 512) 
engineReplaceModel( dff, 512 )
end)
