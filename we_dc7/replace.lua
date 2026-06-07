function Loja ()
Lojatxd = engineLoadTXD ( "mitraffic.txd" )
engineImportTXD ( Lojatxd, 1283 )

end
addEventHandler( "onClientResourceStart", getResourceRootElement(getThisResource()), Loja )