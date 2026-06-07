

local width, height, h_height, r_height, s_width = 500, 520, 70, 40, 15
local renderTarget = dxCreateRenderTarget( width, height, true )
local font = dxCreateFont( "files/font.ttf", 18 )
local posX = ( screenW - width ) / 2
local isScrollActive, scrollCache, scrollColor = _, 0, 0
local players = { }

function getPlayersWithData(data)
 local cn = 0 
 for k,v in ipairs(getElementsByType("player")) do
  if getElementData(v,data) then
   cn = cn + 1
  end
 end
 return cn
end

function getFactionDuty(data)
 local cn = 0 
 for k,v in ipairs(getElementsByType("player")) do
  if getElementData(v,data) and getElementData(v,data.."-ComPonto") then
   cn = cn + 1
  end
 end
 return cn
end


addEventHandler( "onClientRender", root,
	function( )
		if ( getKeyState( "TAB" ) ) then
		 if  getElementData(localPlayer,"Admin") or  getElementData(localPlayer, "Moderador") or  getElementData(localPlayer, "Suporte") then
		 
		 
		  pddutys = 0
 mddutys = 0
 mecdutys = 0
 
 for k,v in ipairs(getElementsByType("player")) do
  if getElementData(v,"Polícia-ComPonto") then
   pddutys = pddutys +1
  -- elseif getElementData(v,"Mecânico-ComPonto") then
  elseif getElementData(v,"Paramédico-ComPonto") then
   mddutys = mddutys +1
  elseif getElementData(v,"Mecânico-ComPonto") then
   mecdutys = mecdutys +1
  end
 end
		 
		     players = getElementsByType( "player" )
			local c_height = #players * r_height
			local posY = ( screenH - ( math.min( c_height, height ) + h_height ) ) / 2
			dxDrawRectangle( posX, posY, width, h_height, tocolor( 224, 165, 0, 255 ), true )
			-- dxDrawImage( posX + 10, posY + ( h_height - 64 ), 64, 64, "files/skins/" .. getElementModel( localPlayer ) .. ".png", 0, 0, 0, tocolor( 255, 255, 255, 255 ), true )
			dxDrawText( #players .. "/100", posX, posY, posX + width - 10, posY + h_height, tocolor( 255, 255, 255, 255 ), 1, font, "right", "center", false, false, true )
			local headerX, headerY = posX + 85, posY + 7
			dxDrawText( "PD : "..pddutys.." / MD : "..mddutys.." / MEC : "..mecdutys.."\nReports : "..getPlayersWithData("Alii:HasReported").."\nPlayers In CS : "..getPlayersWithData("Alii:InCS"), headerX - 75, headerY + 35, headerX + 20, headerY + 22, tocolor( 255, 255, 255, 255 ), 0.55, font, "left", "center", false, false, true )
			
			local offsetY = 0
			local _width = c_height > height and width - s_width - 5 or width
			
			dxSetRenderTarget( renderTarget, true )
			
				for i = 1, #players do
				
					local r, g, b = getPlayerNametagColor( players[ i ] )
					local posY = offsetY - scrollCache
					
					if getElementData(players[i],"Alii:HasReported") then
					 reped = "#fff000(REPORT)"
					else
					 reped = ""
					end
					
					dxDrawRectangle( 0, posY, width, r_height, tocolor( 0, 0, 0, 200 ) )
					dxDrawText( ( getElementData( players[ i ], "ID" ) or 0 ), 0, posY, 50, posY + r_height, tocolor( r, g, b, 255 ), 0.6, font, "center", "center" )
					dxDrawText( getPlayerName( players[ i ] ):gsub( "_", " " ).." "..reped, 60, posY, 160, posY + r_height, tocolor( r, g, b, 255 ), 0.6, font, "left", "center",nil,nil,nil,true )
					dxDrawText( getPlayerPing( players[ i ] ), _width - 70, posY, _width, posY + r_height, tocolor( r, g, b, 255 ), 0.6, font, "center", "center" )
					offsetY = offsetY + r_height
					
				end
				
				if ( width ~= _width ) then
				
					local vRatio = height / c_height
					local s_height = height * vRatio
					local scrollY = ( vRatio * scrollCache ) + 5
					local isHover = isCursorOnElement( posX + _width, posY + scrollY + h_height, s_width, s_height - 10 )
					local r, g, b = interpolateBetween( 138, 43, 226, 138, 43, 226, scrollColor, "Linear" )
					scrollColor = math.min( math.max( isScrollActive and scrollColor + 0.1 or scrollColor - 0.1, 0 ), 1 )
					_dxDrawRectangle( _width, 5, s_width, height - 20, 10, tocolor( 0, 0, 0, 200 ) )
					_dxDrawRectangle( _width, scrollY, s_width, s_height - 20, 10, tocolor( 224, 165, 0, 255 ) )
					
					if ( isHover and getKeyState( "mouse1" ) ) then isScrollActive = not isScrollActive and cursorY( ) - scrollY + 5 or isScrollActive elseif ( not getKeyState( "mouse1" ) ) then isScrollActive = nil end
					
					if ( isScrollActive ) then
						
						scrollCache = math.min( math.max( ( cursorY( ) - isScrollActive ) / vRatio, 0 ), c_height - height )
						
					end
					
				end
				
			dxSetRenderTarget( )
			dxDrawImage( posX, posY + h_height, width, height, renderTarget, 0, 0, 0, tocolor( 255, 255, 255, 255 ), true )
			
		end
		end
		showCursor( getKeyState( "" ) )
	end
)

addEventHandler( "onClientPlayerJoin", root, function( ) players = getElementsByType( "player" ) end )
addEventHandler( "onClientResourceStart", resourceRoot, function( ) players = getElementsByType( "player" ) end )
addEventHandler( "onClientPlayerQuit", root, function( )
 players = getElementsByType( "player" )
 scrollCache = math.min( scrollCache, #players * r_height )
 end )

addEventHandler( "onClientKey", root,
	function( key )
		local c_height = #players * r_height
		if ( getKeyState( "TAB" ) and ( c_height > height ) ) then
			if ( key == "mouse_wheel_up" or key == "arrow_u" ) then
				scrollCache = math.max( scrollCache - r_height, 0 )
			elseif ( key == "mouse_wheel_down" or key == "arrow_d" ) then
				scrollCache = math.min( scrollCache + r_height, c_height - height )
			end
		end
	end
)

addEvent("Alii:PlayBahamasMusic",true)
addEventHandler("Alii:PlayBahamasMusic",root,function(link)
if getSoundPosition(soundhast) then
destroyElement(soundhast)
end
 soundhast = playSound3D(link,1022.4122924805,-1449.5404052734,-38.914039611816)
 setSoundMaxDistance(soundhast, 40)
end)

addEvent("Alii:SetBahamsVol",true)
addEventHandler("Alii:SetBahamsVol",root,function(link)
if getSoundPosition(soundhast) then
setSoundVolume(soundhast,tonumber(link))
end

end)

local carryanimation = false

bones = { -- [idBone] = {rotX, rotY, rotY},
    [22] = {0 ,0, 0},
    [23] = {0 ,0, 120},
    [24] = {-50 ,0, 40},
    [25] = {0 ,0, 10},
}



addEvent("Alii:CarryAnim",true)
addEventHandler("Alii:CarryAnim",root,function(state)
carryanimation = true
end)