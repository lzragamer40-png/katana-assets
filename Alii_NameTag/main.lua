tag = {};
strPlayers = {};

--return
tag.NAMETAG_OFFSET = 1.1;
tag.NAMETAG_WIDTH = 100;
tag.NAMETAG_HEIGHT = 20;
tag.NAMETAG_MAX_DISTANCE = 10;
tag.NAMETAG_SCALE = 3.5;
tag.dxDraw = dxDrawText;

tag.dxCreateFont = dxCreateFont;
tag.nametagFont = tag.dxCreateFont("font.ttf", 23);
tag.size = 0.6;
tag.color = 240;
tag.size2 = "center"
tag.nametagsVisible = true
local function removeHexFromString(string)
	return string.gsub(string, "#%x%x%x%x%x%x","")
end



showids = false

local screenW, screenH = guiGetScreenSize()
local xx, yy = (screenW/1366), (screenH/768)


function dxDraw3DText(text,x,y,z,red,blue,green,alpha,size,maxDistance) 
if text and x and y and z and red and blue and green and alpha and size and maxDistance then 
local a, b, c = getElementPosition (localPlayer) 
local thex, they, thez = getScreenFromWorldPosition( x, y, z ) 
if a and b and c and thex and they and thez <= maxDistance then 
if thex and they then 
dxDrawText( text, thex+1, they, _, _, tocolor( 0, 0, 0, alpha ), size, "default", "center", "center" ) 
dxDrawText( text, thex, they, _, _, tocolor( red, blue, green, alpha ), size, "default", "center", "center" ) 
   end 
  end 
 end 
end 
  


addEventHandler("onClientRender", root, function ()

if getElementData(localPlayer,"Alii:ADTAG") and getElementData(localPlayer,"Alii:ADTAG") ~= "" then
for k,v in ipairs(getElementsByType("vehicle")) do
local x,y,z = getElementPosition(v)
dxDraw3DText("============\nID : "..(getElementData(v,"ID") or "NIL").."\nOWNER : "..(getElementData(v,"ZN-Dono") or "NIL").."\n============",x,y,z+1.4,255,255,255,255,1.3,10)
end
end


	local cx, cy, cz = getCameraMatrix()
	for player, info in pairs(strPlayers) do
		local px, py, pz = getElementPosition(player)		
		local x, y = getScreenFromWorldPosition(px, py, pz + tag.NAMETAG_OFFSET)
		if x then
			tag.distance = getDistanceBetweenPoints3D(cx, cy, cz, px, py, pz)
			
									if getElementData(localPlayer,"Alii:InPaintBall") and getElementDimension(localPlayer) == getElementDimension(player) and getElementData(localPlayer,"Alii:Paintball:Team") == getElementData(player,"Alii:Paintball:Team") then
			-- if strPlayers[localPlayer] then
 -- strPlayers[localPlayer] = nil
-- end
				local scale = 1 / tag.distance * tag.NAMETAG_SCALE
				local width = tag.NAMETAG_WIDTH * scale
				local height = tag.NAMETAG_HEIGHT * scale
				local nx, ny = x - width / 2, y - height / 2
				
				if getElementData(player,"Alii:Paintball:Team") == 1 then
				team = "#fcba03[⭐]"
				elseif getElementData(player,"Alii:Paintball:Team") == 2 then
				team = "#fc4e03[⭐]"
				end
				
				
			 	dxDrawBorderedText(0.5,getPlayerName(player):gsub("_"," ").." | "..math.floor((tag.distance-2)).." M "..team, nx, ny, nx + width, ny + height, tocolor(tag.color, tag.color, tag.color, tag.color), tag.size,tag.size, tag.nametagFont, tag.size2, tag.size2,false,false,false,true)

			end

			
			if tag.distance < tag.NAMETAG_MAX_DISTANCE then

				local name = info.name or "false"
				local id = info.ids or "false"
				

				local obsh = "("..id..")"
				
				local adminname = getElementData(player,"Alii:LastMessage") or ""
				local scale = 1 / tag.distance * tag.NAMETAG_SCALE
				local width = tag.NAMETAG_WIDTH * scale
				local height = tag.NAMETAG_HEIGHT * scale
				local nx, ny = x - width / 2, y - height / 2
				-- dxDrawRectangle(nx, ny+0.1, xx*100, yy*20,tocolor(0,0,0,200))
				if showids then
				  -- tag.dxDraw(""..obsh.." "..adminname, nx, ny+0.1, nx + width, ny + height, tocolor(0, 0, 0), tag.size,tag.size, tag.nametagFont, tag.size2, tag.size2,false,false,false,true)
				  dxDrawBorderedText(0.5,""..obsh.." "..adminname..""..info.adtag, nx, ny, nx + width, ny + height, tocolor(tag.color, tag.color, tag.color, tag.color), tag.size,tag.size, tag.nametagFont, tag.size2, tag.size2,false,false,false,true)
			    end


				if info.voice then
				
				if adminname and adminname ~= "" or info.adtag and info.adtag ~= "" or info.voice then
				  dxDrawBorderedText(0.5,"#ffa200"..obsh.."#ffffff "..adminname..""..info.adtag, nx, ny, nx + width, ny + height, tocolor(tag.color, tag.color, tag.color, tag.color), tag.size,tag.size, tag.nametagFont, tag.size2, tag.size2,false,false,false,true)
			    end
				
                else
				
				if adminname and adminname ~= "" or info.adtag and info.adtag ~= "" or info.voice then
				  dxDrawBorderedText(0.5,""..obsh.." "..adminname..""..info.adtag, nx, ny, nx + width, ny + height, tocolor(tag.color, tag.color, tag.color, tag.color), tag.size,tag.size, tag.nametagFont, tag.size2, tag.size2,false,false,false,true)
			    end
				
			    end
			end
			

			
		end
	end
end)

function dxDrawBorderedText (outline, text, left, top, right, bottom, color, scale, font, alignX, alignY, clip, wordBreak, postGUI, colorCoded, subPixelPositioning, fRotation, fRotationCenterX, fRotationCenterY)
    for oX = (outline * -1), outline do
        for oY = (outline * -1), outline do
            dxDrawText (string.gsub(text, "#%x%x%x%x%x%x", "") , left + oX, top + oY, right + oX, bottom + oY, tocolor(0, 0, 0, 255), scale, font, alignX, alignY, clip, wordBreak, postGUI, colorCoded, subPixelPositioning, fRotation, fRotationCenterX, fRotationCenterY)
        end
    end
    dxDrawText (text, left, top, right, bottom, color, scale, font, alignX, alignY, clip, wordBreak, postGUI, colorCoded, subPixelPositioning, fRotation, fRotationCenterX, fRotationCenterY)
end

function tag.showPlayer(player)
	if not isElement(player) then
		return false
	end
	setPlayerNametagShowing(player, false)

	strPlayers[player] = {name = player.name,ids = getElementData(player,"ID") or "false",adname = getElementData(localPlayer,"Alii:LastMessage") or "",adtag = getElementData(player,"Alii:ADTAG") or "",voice = getElementData(player,"Alii:Voice") or false}
	return true
end

addEventHandler("onClientElementStreamIn", root, function ()
	if source.type == "player" then
		tag.showPlayer(source)
	end
end)

addEventHandler("onClientElementStreamOut", root, function ()
	if source.type == "player" then
		strPlayers[source] = nil
	end
end)

addEventHandler("onClientPlayerQuit", root, function ()
	strPlayers[source] = nil
end)

addEventHandler("onClientPlayerJoin", root, function ()
	if isElementStreamedIn(source) then
		tag.showPlayer(source)
	end
	setPlayerNametagShowing(source, false)
end)

addEventHandler("onClientPlayerSpawn", root, function ()
	if isElementStreamedIn(source) then
		tag.showPlayer(source)
	end
end)

addEventHandler("onClientElementDataChange", root, function(dataName, oldValue)
	
	if dataName == "Passport" then
		tag.showPlayer(source)
	end
end)

addEventHandler("onClientResourceStart", resourceRoot, function ()
	for i, player in ipairs(getElementsByType("player")) do
		if isElementStreamedIn(player) then
			tag.showPlayer(player)
		end
		setPlayerNametagShowing(player, false)
	end

end)

function setVisible(visible)
	tag.nametagsVisible = not not visible
end

setTimer(function()
	for i, player in ipairs(getElementsByType("player")) do
		if isElementStreamedIn(player) then
			tag.showPlayer(player)
		end
	end
end,100,0)
bindKey("num_7","down",function()
 if isTimer(timeshow) then return end
 showids = true
 
 setTimer(function()
  showids = false
 end,3000,1)
end)

bindKey("lalt","down",function()
 if isTimer(timeshow) then return end
 showids = true
 setTimer(function()
  showids = false
 end,3000,1)
end)


-- addEventHandler("onClientPlayerVoiceStart",root,function()
 -- setElementData(source,"Alii:Voice",true)
-- end)

-- addEventHandler("onClientPlayerVoiceStop",root,function()
 -- setElementData(source,"Alii:Voice",false)
-- end)


