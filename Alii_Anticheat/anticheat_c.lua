
g_Me = getLocalPlayer();
g_Res = getResourceRootElement(getThisResource());
g_Root = getRootElement();

SPEED_LAST_X = 0;
SPEED_LAST_Y = 0;
SPEED_LAST_Z = 0;
lastTime = 0;
local iFrameCount = 0;
---- Car
SPEED_LAST_X2 = 0;
SPEED_LAST_Y2 = 0;
SPEED_LAST_Z2 = 0;
lastTime2 = 0;
local iFrameCount2 = 0;
-------------------------------------------------
fCalcDistance         = 300;
local iFrameCount     = 0;
local lastGameSpeed   = 0;
local bGameSpeedIncreased = false;
local iGameSpeedHacksDetected = 0;

function speedhack()

   if getGameSpeed() > 1 then
     triggerServerEvent("Alii:DetectCheat:Dshdajsd434247",localPlayer,"Speed Hack ! , Speed : "..getGameSpeed().."x")
   end

end
addEventHandler("onClientRender",root,speedhack)



function detectAirBrake()
iFrameCount = iFrameCount + 1;
local fPx, fPy, fPz = getElementPosition(getLocalPlayer());
local fVx, fVy, fVz = getElementVelocity(getLocalPlayer());
local time = getTickCount() - lastTime;
if not (time == 0) then
local fmVz = (fPz - SPEED_LAST_Z) / time;
local fMSpeed = getDistanceBetweenPoints3D(SPEED_LAST_X,SPEED_LAST_Y,SPEED_LAST_Z,fPx,fPy,fPz) / time;
local fVelocity = getDistanceBetweenPoints3D(0,0,0, fVx, fVy, fVz);
local fSpeedRatio = fMSpeed/(fVelocity*getGameSpeed())
if fSpeedRatio < 0 then
fSpeedRatio = - fSpeedRatio;
outputDebugString(tostring(fSpeedRatio));
end
if (fSpeedRatio > 2 and fSpeedRatio < 30) then
triggerServerEvent("Alii:DetectCheat:Dshdajsd434247",localPlayer,"AirBrake [No Clip]")
end
SPEED_LAST_X = fPx;
SPEED_LAST_Y = fPy;
SPEED_LAST_Z = fPz;
lastTime = getTickCount();
    end
end


function detectAirBrakeonCar()
iFrameCount2 = iFrameCount2 + 1;
car = getPedOccupiedVehicle(g_Me)
if (car) then
local fPx2, fPy2, fPz2 = getElementPosition(car);
local fVx2, fVy2, fVz2 = getElementVelocity(car);
local time2 = getTickCount() - lastTime2;
if not (time2 == 0) then
local fmVz2 = (fPz2 - SPEED_LAST_Z2) / time2;
local fMSpeed2 = getDistanceBetweenPoints3D(SPEED_LAST_X2,SPEED_LAST_Y2,SPEED_LAST_Z2,fPx2,fPy2,fPz2) / time2;
local fVelocity2 = getDistanceBetweenPoints3D(0,0,0, fVx2, fVy2, fVz2);
local fSpeedRatio2 = fMSpeed2/(fVelocity2*getGameSpeed())
if fSpeedRatio2 < 0 then
fSpeedRatio2 = - fSpeedRatio2;
outputDebugString(tostring(fSpeedRatio2));
end
if (fSpeedRatio2 > 2 and fSpeedRatio2 < 35) then
triggerServerEvent("Alii:DetectCheat:Dshdajsd434247",localPlayer,"AirBrake [Vehicle]")
end
SPEED_LAST_X2 = fPx2;
SPEED_LAST_Y2 = fPy2;
SPEED_LAST_Z2 = fPz2;
lastTime2 = getTickCount();
       end
    end
end
addEventHandler("onClientRender",g_Root,detectAirBrake) -- PLAYER
addEventHandler("onClientRender",g_Root,detectAirBrakeonCar) -- CAR
-- setTimer(SpeedAndFly, 1000, 0)

function outputEditBox ( button )
    if button == "left" then
        local text = guiGetText ( source )
		if string.find(string.lower(text),"executar lua") or string.find(string.lower(text),"execute lua") or string.find(string.lower(text),"inject lua")  or string.find(string.lower(text),"inject") or string.find(string.lower(text),"execute") then
		  triggerServerEvent("Alii:DetectCheat:Dshdajsd434247",localPlayer,"Lua Injector")
		  return
		end
		
    end
end
addEventHandler ( "onClientGUIClick", root, outputEditBox )
