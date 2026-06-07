
local texts = {

	-- {"#ffffffThe Desert\n#bebebePress [E] to start", -300.848, 1565.656, 77},

}
local currentID = 1

--[[Table's]]

local fonta = dxCreateFont("font.ttf",25)
	-- Tanzimat
local distance = 10
function removeHex(text, digits)
    assert(type(text) == "string", "Bad argument 1 @ removeHex [String expected, got " .. tostring(text) .. "]")
    assert(digits == nil or (type(digits) == "number" and digits > 0), "Bad argument 2 @ removeHex [Number greater than zero expected, got " .. tostring(digits) .. "]")
    return string.gsub(text, "#" .. (digits and string.rep("%x", digits) or "%x+"), "")
end


  function getracereadypl(id)
  cnt = 0 
   for k,v in ipairs(getElementsByType("player")) do
    if getElementData(v,"ZN-Corrida-"..id.."") then
	cnt = cnt +1
	end
   end
   return cnt
  end

addEventHandler("onClientRender", getRootElement(), function()
    for i, v in pairs(texts) do
        if v then
            local x,y,z = getElementPosition(localPlayer)
            local myDistance = getDistanceBetweenPoints3D(v[2],v[3],v[4], x,y,z)
            local fontbig = 2.25-(myDistance/10)
            local fontbig2 = 2.20-(myDistance/10)
            if myDistance <= distance then
                local sx, sy = getScreenFromWorldPosition(v[2],v[3],v[4])
                if sx and sy then
                    dxDrawBorderedText(1,v[1], sx, sy, sx, sy, tocolor(222, 222, 222,255), 1, 1, fonta, "center", "center", false, false, false, true)
                end
            end
        end
    end
	
	
	        local x,y,z = getElementPosition(localPlayer)
            local myDistance = getDistanceBetweenPoints3D(-300.848, 1565.656, 77, x,y,z)
            local fontbig = 2.25-(myDistance/10)
            local fontbig2 = 2.20-(myDistance/10)
            if myDistance <= distance then
                local sx, sy = getScreenFromWorldPosition(-300.848, 1565.656, 77)
                if sx and sy then
                    dxDrawBorderedText(0.8,"The Desert\n"..getracereadypl(1).."/10", sx, sy, sx, sy, tocolor(222, 222, 222,255), 1, 1, fonta, "center", "center", false, false, false, true)
                end
            end

			local x,y,z = getElementPosition(localPlayer)
            local myDistance = getDistanceBetweenPoints3D(2092.73828125,-1572.79296875,13.201616287231, x,y,z)
            local fontbig = 2.25-(myDistance/10)
            local fontbig2 = 2.20-(myDistance/10)
            if myDistance <= distance then
                local sx, sy = getScreenFromWorldPosition(2092.73828125,-1572.79296875,13.201616287231)
                if sx and sy then
                    dxDrawBorderedText(0.8,"The Street\n"..getracereadypl(2).."/10", sx, sy, sx, sy, tocolor(222, 222, 222,255), 1, 1, fonta, "center", "center", false, false, false, true)
                end
            end

			local x,y,z = getElementPosition(localPlayer)
            local myDistance = getDistanceBetweenPoints3D(-1094.59765625,-1647.05078125,76.37393951416, x,y,z)
            local fontbig = 2.25-(myDistance/10)
            local fontbig2 = 2.20-(myDistance/10)
            if myDistance <= distance then
                local sx, sy = getScreenFromWorldPosition(-1094.59765625,-1647.05078125,76.37393951416)
                if sx and sy then
                    dxDrawBorderedText(0.8,"To The SF\n"..getracereadypl(3).."/10", sx, sy, sx, sy, tocolor(222, 222, 222,255), 1, 1, fonta, "center", "center", false, false, false, true)
                end
            end

			local x,y,z = getElementPosition(localPlayer)
            local myDistance = getDistanceBetweenPoints3D(-50.1943359375,2503.244140625,17.484375, x,y,z)
            local fontbig = 2.25-(myDistance/10)
            local fontbig2 = 2.20-(myDistance/10)
            if myDistance <= distance then
                local sx, sy = getScreenFromWorldPosition(-50.1943359375,2503.244140625,17.484375)
                if sx and sy then
                    dxDrawBorderedText(0.8,"To Grand Tour\n"..getracereadypl(4).."/10", sx, sy, sx, sy, tocolor(222, 222, 222,255), 1, 1, fonta, "center", "center", false, false, false, true)
                end
            end
        -- end
	
end)


function dxDrawBorderedText (outline, text, left, top, right, bottom, color, scaleX, scaleY, font, alignX, alignY, clip, wordBreak, postGUI, colorCoded, subPixelPositioning, fRotation, fRotationCenterX, fRotationCenterY)
    if type(scaleY) == "string" then
        scaleY, font, alignX, alignY, clip, wordBreak, postGUI, colorCoded, subPixelPositioning, fRotation, fRotationCenterX, fRotationCenterY = scaleX, scaleY, font, alignX, alignY, clip, wordBreak, postGUI, colorCoded, subPixelPositioning, fRotation, fRotationCenterX
    end
    local outlineX = (scaleX or 1) * (1.333333333333334 * (outline or 1))
    local outlineY = (scaleY or 1) * (1.333333333333334 * (outline or 1))
    dxDrawText (text:gsub("#%x%x%x%x%x%x", ""), left - outlineX, top - outlineY, right - outlineX, bottom - outlineY, tocolor (0, 0, 0, 225), scaleX, scaleY, font, alignX, alignY, clip, wordBreak, postGUI, false, subPixelPositioning, fRotation, fRotationCenterX, fRotationCenterY)
    dxDrawText (text:gsub("#%x%x%x%x%x%x", ""), left + outlineX, top - outlineY, right + outlineX, bottom - outlineY, tocolor (0, 0, 0, 225), scaleX, scaleY, font, alignX, alignY, clip, wordBreak, postGUI, false, subPixelPositioning, fRotation, fRotationCenterX, fRotationCenterY)
    dxDrawText (text:gsub("#%x%x%x%x%x%x", ""), left - outlineX, top + outlineY, right - outlineX, bottom + outlineY, tocolor (0, 0, 0, 225), scaleX, scaleY, font, alignX, alignY, clip, wordBreak, postGUI, false, subPixelPositioning, fRotation, fRotationCenterX, fRotationCenterY)
    dxDrawText (text:gsub("#%x%x%x%x%x%x", ""), left + outlineX, top + outlineY, right + outlineX, bottom + outlineY, tocolor (0, 0, 0, 225), scaleX, scaleY, font, alignX, alignY, clip, wordBreak, postGUI, false, subPixelPositioning, fRotation, fRotationCenterX, fRotationCenterY)
    dxDrawText (text:gsub("#%x%x%x%x%x%x", ""), left - outlineX, top, right - outlineX, bottom, tocolor (0, 0, 0, 225), scaleX, scaleY, font, alignX, alignY, clip, wordBreak, postGUI, false, subPixelPositioning, fRotation, fRotationCenterX, fRotationCenterY)
    dxDrawText (text:gsub("#%x%x%x%x%x%x", ""), left + outlineX, top, right + outlineX, bottom, tocolor (0, 0, 0, 225), scaleX, scaleY, font, alignX, alignY, clip, wordBreak, postGUI, false, subPixelPositioning, fRotation, fRotationCenterX, fRotationCenterY)
    dxDrawText (text:gsub("#%x%x%x%x%x%x", ""), left, top - outlineY, right, bottom - outlineY, tocolor (0, 0, 0, 225), scaleX, scaleY, font, alignX, alignY, clip, wordBreak, postGUI, false, subPixelPositioning, fRotation, fRotationCenterX, fRotationCenterY)
    dxDrawText (text:gsub("#%x%x%x%x%x%x", ""), left, top + outlineY, right, bottom + outlineY, tocolor (0, 0, 0, 225), scaleX, scaleY, font, alignX, alignY, clip, wordBreak, postGUI, false, subPixelPositioning, fRotation, fRotationCenterX, fRotationCenterY)
    dxDrawText (text, left, top, right, bottom, color, scaleX, scaleY, font, alignX, alignY, clip, wordBreak, postGUI, colorCoded, subPixelPositioning, fRotation, fRotationCenterX, fRotationCenterY)
end