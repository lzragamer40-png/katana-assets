

local screenW, screenH = guiGetScreenSize()
local x, y = (screenW/1366), (screenH/768)

local font1 = dxCreateFont("assets/font.otf",y*18)
local font2 = dxCreateFont("assets/font.otf",y*11)
local font3 = dxCreateFont("assets/font.otf",y*20)

vehicles = {
 -- {"NAME",1,100},
 -- {"NAME2",1,100},
 -- {"NAME3",1,100},
 -- {"NAME4",1,100},
 -- {"NAME5",1,100},
}
jelo = {}
jelo1 = {}
selectednum = {}
showvehhlist = false
addEventHandler("onClientRender",root,function()
 -- if 1==1 then
 if showvehhlist then
  dxDrawImage(0,0,screenW,screenH,":we_accounts/files/fade.png")
  
  
  if #vehicles == 0  then
  dxDrawText ( "You Dont Have\nAny Car In Parking.", x*(105),y*(300),x*290,y*117, tocolor ( 255, 255, 255, 255 ), 1, font3 , "center") 
  return
  end
  
  betwe = 0
  for k,v in ipairs(vehicles) do

    betwe = betwe + 100
	if isCursorOnElement(x*70,y*(betwe-60),x*290,y*117) then
	if (jelo[k] or 0) < 20 then
	 jelo[k] = (jelo[k] or 0) + 3
	end
	else
	if (jelo[k] or 0) > 0 then
	 jelo[k] = (jelo[k] or 0) - 3
	end
	end

	if isCursorOnElement(x*70,y*(betwe-60),x*290,y*117) then
	if (jelo1[k] or 0) < 25 then
	 jelo1[k] = (jelo1[k] or 0) + 3
	end
	else
	if (jelo1[k] or 0) > 0 then
	 jelo1[k] = (jelo1[k] or 0) - 3
	end
	end
	dxDrawImage(x*(50+(jelo[k] or 0)),y*(betwe-60),x*290,y*117,"assets/row.png")
	-- dxDrawImage(x*(140+(jelo[k] or 0)),y*(betwe+10),x*110,y*27,"assets/bt.png",0,0,0,tocolor(35,35,35,200))
	roundedRectangle(x*(120+(jelo[k] or 0)),y*(betwe+10),x*150,y*25,tocolor(214, 151, 69),tocolor(214, 151, 69),false)

	dxDrawText ( v[1], x*(105+(jelo1[k] or 0)),y*(betwe-40),x*290,y*117, tocolor ( 255, 255, 255, 255 ), 1, font1 , "center" )
	dxDrawText ( "ID : "..v[2].." | Fuel : "..v[3].."%", x*(105+(jelo1[k] or 0)),y*(betwe-10),x*290,y*117, tocolor ( 255, 255, 255, 255 ), 1, font2 , "center" )
	
	if selectednum[k] then
	dxDrawText ( "Take Vehicle", x*(105+(jelo1[k] or 0)),y*(betwe+12),x*290,y*117, tocolor ( 255, 255, 255, 255 ), 1, font2 , "center" )
	else
	dxDrawText ( "Select Vehicle", x*(105+(jelo1[k] or 0)),y*(betwe+12),x*290,y*117, tocolor ( 255, 255, 255, 255 ), 1, font2 , "center" )
	end

	
  end
  
  
 end
end)

canbackspace = false
addEvent("Alii:ShowVehicleList",true)
addEventHandler("Alii:ShowVehicleList",root,
function (datavehs,x,y,z,rot)
 showvehhlist = true
 vehicles = datavehs
 carx = x
 cary = y
 carz = z
 carrot = rot
 setTimer(function()
  canbackspace = true
  triggerEvent("ZN-MsgBox", localPlayer, "Press (( BACKSPACE )) To exit.", "info", 2000)
 end,700,1)
end)

function clicked(Button, State)
    if showvehhlist and Button == "left" and State == "down" then
	  betwe = 0
      for k,v in ipairs(vehicles) do
       betwe = betwe + 100
	
	   if isCursorOnElement(x*(120+(jelo[k] or 0)),y*(betwe+10),x*150,y*25) then
	    if not selectednum[k] then
		for k,v in ipairs(vehicles) do
selectednum[k] = false
end
		 selectednum[k] = true
		 ownerdata = v[4]
		 triggerServerEvent("Alii:SpawnCarByID",localPlayer,localPlayer,v[2],carx,cary,carz,carrot,ownerdata)
		else
		for k,v in ipairs(vehicles) do
selectednum[k] = false
end
		 fadeCamera(false)
		 showvehhlist = false
		 setTimer(function()
		 fadeCamera(true)
		 triggerServerEvent("Alii:WarpInParkingVehicle",localPlayer,nil)
		 end,2000,1)
		end
		
	   end
	   
	  end
	end
end
addEventHandler("onClientClick", getRootElement(), clicked)

bindKey("backspace","down",function()
if canbackspace then

for k,v in ipairs(vehicles) do
selectednum[k] = false
end

triggerServerEvent("Alii:WarpInParkingVehicle",localPlayer,true)
 canbackspace = false
 showvehhlist = false
 
end
end)



function isCursorOnElement( posX, posY, width, height )
    if isCursorShowing( ) then
        local mouseX, mouseY = getCursorPosition( )
        local clientW, clientH = guiGetScreenSize( )
        local mouseX, mouseY = mouseX * clientW, mouseY * clientH
        if ( mouseX > posX and mouseX < ( posX + width ) and mouseY > posY and mouseY < ( posY + height ) ) then
            return true
        end
    end
    return false
end

function roundedRectangle(x, y, w, h, borderColor, bgColor, postGUI)
    if (x and y and w and h) then
        if (not borderColor) then
            borderColor = tocolor(0, 255, 0, 200);
        end

        if (not bgColor) then
            bgColor = borderColor;
        end

        --> Background
        dxDrawRectangle(x, y, w, h, bgColor, postGUI);

        --> Border
        dxDrawRectangle(x + 2, y - 1, w - 4, 1, borderColor, postGUI); -- top
        dxDrawRectangle(x + 2, y + h, w - 4, 1, borderColor, postGUI); -- bottom
        dxDrawRectangle(x - 1, y + 2, 1, h - 4, borderColor, postGUI); -- left
        dxDrawRectangle(x + w, y + 2, 1, h - 4, borderColor, postGUI); -- right
    end
end




local sm = {moov = 0}

local function removeCamHandler()
    if (sm.moov == 1) then
        sm.moov = 0
    end
end

local start, animTime
local tempPos, tempPos2 = {{},{}}, {{},{}}

local function camRender()
    local now = getTickCount()
    if (sm.moov == 1) then
        local x1, y1, z1 = interpolateBetween(tempPos[1][1], tempPos[1][2], tempPos[1][3], tempPos2[1][1], tempPos2[1][2], tempPos2[1][3], (now-start) / animTime, "InOutQuad")
        local x2, y2, z2 = interpolateBetween(tempPos[2][1], tempPos[2][2], tempPos[2][3], tempPos2[2][1], tempPos2[2][2], tempPos2[2][3], (now-start) / animTime, "InOutQuad")
        setCameraMatrix(x1, y1, z1, x2, y2, z2)
    else
        removeEventHandler("onClientRender", root, camRender)
        -- fadeCamera(true)
    end
end

function smoothMoveCamera(x1, y1, z1, x1t, y1t, z1t, x2, y2, z2, x2t, y2t, z2t, time)
    if(sm.moov == 1) then
        killTimer(timer1)
        -- killTimer(timer2)
        removeEventHandler("onClientRender", root, camRender)
        -- fadeCamera(true)
    end
    -- fadeCamera(true)
    sm.moov = 1
    timer1 = setTimer(removeCamHandler, time, 1)
    -- timer2 = setTimer(fadeCamera, time - 1000, 1, false)
    start = getTickCount()
    animTime = time
    tempPos[1], tempPos[2] = {x1, y1, z1}, {x1t, y1t, z1t}
    tempPos2[1], tempPos2[2] = {x2, y2, z2}, {x2t, y2t, z2t}
    addEventHandler("onClientRender", root, camRender)
    return true
end
addEvent("Alii:SmoothMoveCamera",true)
addEventHandler("Alii:SmoothMoveCamera",root,function( x2, y2, z2, x2t, y2t, z2t)
local x1, y1, z1, x1t, y1t, z1t = getCameraMatrix ()
smoothMoveCamera(x1, y1, z1, x1t, y1t, z1t, x2, y2, z2, x2t, y2t, z2t, 500)
end)