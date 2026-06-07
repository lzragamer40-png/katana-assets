function replaceModel()

col_model = engineLoadCOL ( "data/model.col" )
engineReplaceCOL ( col_model, 1900 )

txd_model = engineLoadTXD ( "data/model.txd" )
engineImportTXD ( txd_model, 1900 )

dff_model = engineLoadDFF ( "data/model.dff", 1900 )
engineReplaceModel ( dff_model, 1900 )

end
addEventHandler ( "onClientResourceStart", getResourceRootElement(getThisResource()), replaceModel)
addCommandHandler ( "reloadcar", replaceModel )