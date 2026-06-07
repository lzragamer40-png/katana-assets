addEventHandler( "onClientResourceStart", resourceRoot,
    function()

texShader = dxCreateShader ( "texreplace.fx" )
siteM16 = dxCreateTexture("aim.png")


dxSetShaderValue(texShader,"gTexture",siteM16)
engineApplyShaderToWorldTexture(texShader,"siteM16")
        end
)