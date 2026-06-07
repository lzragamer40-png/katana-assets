
screenX, screenY = guiGetScreenSize()
x, y = 1366, 768
relX, relY = screenX/x, screenY/y

chaletlondon = dxCreateFont("fonts/chaletlondon.ttf", 24*relY, false, "antialiased")
fontawesome = dxCreateFont("fonts/fontawesome.otf", 24*relY, false, "antialiased")
signpainter = dxCreateFont("fonts/signpainter.ttf", 28*relY, false, "antialiased")


function getValidKey (key)
	local validKeys = {["0"] = true, ["1"] = true, ["2"] = true, ["3"] = true, ["4"] = true, ["5"] = true, ["6"] = true, ["7"] = true, ["8"] = true, ["9"] = true, ["q"] = true, ["w"] = true, ["e"] = true, ["r"] = true, ["t"] = true, ["z"] = true, ["u"] = true, ["i"] = true, ["o"] = true, ["p"] = true, ["ő"] = true, ["ú"] = true, ["ö"] = true, ["ü"] = true, ["ó"] = true, ["a"] = true, ["s"] = true, ["d"] = true, ["f"] = true, ["g"] = true, ["h"] = true, ["j"] = true, ["k"] = true, ["l"] = true, ["é"] = true, ["á"] = true, ["ű"] = true, ["í"] = true, ["y"] = true, ["x"] = true, ["c"] = true, ["v"] = true, ["b"] = true, ["n"] = true, ["m"] = true, [","] = true, ["."] = true, ["-"] = true, 
	["!"] = true, ["?"] = true, ["#"] = true, ["&"] = true, ["@"] = true, ["$"] = true, ["'"] = true, ["\""] = true, ["%"] = true, ["+"] = true, ["="] = true, ["("] = true, [")"] = true, [" "] = true}

	if (validKeys[string.lower(key)]) then
		return true
	else
		return false
	end
end

function backspace(text)
	local ki = ""
	for i=0, utfLen(text)-2 do
		ki = ki..utfSub( text, i+1, i+1 )
	end
	return ki
end

function passwordCode (password)
	local length = utfLen(password)
	return string.rep ("*", length)
end

function isMouseInPosition (x, y, width, height)
	if (not isCursorShowing()) then
		return false
	end
	local sx, sy = guiGetScreenSize ( )
	local cx, cy = getCursorPosition ( )
	local cx, cy = ( cx * sx ), ( cy * sy )
	
	return ( ( cx >= x and cx <= x + width ) and ( cy >= y and cy <= y + height ) )
end


local DutyPanelState = false
local panelX, panelY, panelWidth, rowHeight = 32*relX, 32*relY, 325*relX, 30*relY
local currentCategory = 1
local hoveredMenu = 1
local notificationData = {
	["text"] = false,
	["height"] = 0,
	["state"] = "",
	["tick"] = 0,
	["timer"] = nil
}
local PoliceDutyPanelCategories = {
	[1] = {
		["categoryName"] = "Police Duty",
		["subMenu"] = {
			[1] = {"button", "Citizen Clothes", "Alii:Citizen"},
			[2] = {"button", "Faction Clothes", "Alii:Faction:PD"},
		}
	},

}

function playSoundEffect(soundName)
	if soundName then
		local soundElement = playSound("sounds/"..soundName..".mp3", false)
		
		setSoundVolume(soundElement, 0.5)
	end
end

function createNotification(text)
	if (notificationData["timer"]) then
		if (isTimer(notificationData["timer"])) then
			killTimer(notificationData["timer"])
		end
	end
	
	notificationData = {
		["text"] = text,
		["height"] = 0,
		["state"] = "show",
		["tick"] = getTickCount(),
		["timer"] = nil
	}
	
	playSoundEffect("notification")
end

canopen = false

function showDutyPanel ()


	if DutyPanelState then return end

	DutyPanelState = true
	showChat(false)
	fadeCamera(true)
	showCursor(true)
	-- guiSetInputMode("no_binds")
	-- guiSetInputEnabled(true)
	
	addEventHandler("onClientRender", root, render)
	addEventHandler ("onClientCharacter", root, typing)
	addEventHandler("onClientKey", root, key)
	addEventHandler("onClientCursorMove", root, cursorMove)
	addEventHandler ("onClientClick", root, cursorClick)


end



-- local pdduty = createMarker ( 1177.0068359375,-1310.2060546875,148.83911132812+9, "cylinder", 1.4, 66, 135, 245, 0 )
local pdduty = createMarker ( 1176.2412109375,-1312.5478515625,146.60311889648-0.95, "cylinder", 1.4, 66, 135, 245, 100 )
setElementDimension(pdduty,1)
-- setElementDimension(pdduty11,1)

addEventHandler("onClientMarkerHit",pdduty,function(player,dim)
 if player == localPlayer and dim then
 local x,y,z = getElementPosition(player)
 -- if z > 145 or z < 147 then return end
    local PoliceDutyPanelCategories = {
	 [1] = {
		["categoryName"] = "Police Duty",
		["subMenu"] = {
			[1] = {"button", "Citizen Clothes", "Alii:Citizen"},
			[2] = {"button", "Faction Clothes", "Alii:Faction:PD"},
		}
	 },
    }
	
	DutyPanelCategories = PoliceDutyPanelCategories
	showDutyPanel ()
	
 end
end)


function hideDutyPanel ()
	if not DutyPanelState then return end

	DutyPanelState = false
	removeEventHandler("onClientRender", root, render)
	removeEventHandler("onClientCharacter", root, typing)
	removeEventHandler("onClientKey", root, key)
	removeEventHandler("onClientCursorMove", root, cursorMove)
	removeEventHandler ("onClientClick", root, cursorClick)
	showCursor(false)
	guiSetInputMode("allow_binds")
	-- guiSetInputEnabled(false)
	showChat(true)


end
-- bindKey("F2", "down", hideDutyPanel)



function render ()
	if (DutyPanelState) then
		dxDrawRectangle(panelX, panelY, panelWidth, 80*relY, tocolor(cr, cg, cb, alphabg))
		dxDrawText(servername, panelX*1*relX, panelY+10, panelWidth+panelX-10*relX, 80*relY+panelY, tocolor(255, 255, 255, 255), 1, signpainter, "center", "center")
		dxDrawRectangle(panelX, panelY+80*relY, panelWidth, rowHeight, tocolor(0, 0, 0, 255))

		if (notificationData["text"]) then
			if (notificationData["state"] == "show") then
				local animProgress = (getTickCount() - notificationData["tick"]) / 200
				local animState = interpolateBetween(0, 0, 0, 80*relY, 0, 0, animProgress, "Linear")
				
				notificationData["height"] = animState
				
				if (animProgress > 1) then
					notificationData["state"] = "fix"
					
					notificationData["timer"] = setTimer(function()
						notificationData["tick"] = getTickCount()
						notificationData["state"] = "hide"
					end, string.len(notificationData["text"]) * 45 + 5000, 1)
				end
			elseif (notificationData["state"] == "hide") then
				local animProgress = (getTickCount() - notificationData["tick"]) / 300
				local animState = interpolateBetween(80*relY, 0, 0, 0, 0, 0, animProgress, "Linear")
				
				notificationData["height"] = animState
				
				if (animProgress > 1) then
					notificationData["text"] = false
				end
			elseif (notificationData["state"] == "fix") then
				notificationData["height"] = (80*relY)
			end
			
			dxDrawRectangle(panelX, panelY, panelWidth, notificationData["height"], tocolor(0, 0, 0, 210))
			
			if (notificationData["height"] == (80*relY)) then
				dxDrawText(notificationData["text"], panelX, panelY, panelWidth+panelX, notificationData["height"]+panelY, tocolor(255, 255, 255, 255), 0.5, chaletlondon, "center", "center")
			end
		end

		dxDrawText(utf8.upper(DutyPanelCategories[currentCategory]["categoryName"]), panelX+10*relX, panelY+80*relY, panelWidth+panelX+10*relX, rowHeight+panelY+80*relY, tocolor(53, 76, 115, 255), 0.5, chaletlondon, "left", "center")
		dxDrawText(""..hoveredMenu.."/"..#DutyPanelCategories[currentCategory]["subMenu"].."", panelX+10*relX, panelY+80*relY, panelWidth+panelX-10*relX, rowHeight+panelY+80*relY, tocolor(53, 76, 115, 255), 0.5, chaletlondon, "right", "center")

		currentY = panelY+80*relY+rowHeight
		for k, v in ipairs(DutyPanelCategories[currentCategory]["subMenu"]) do
			bgColor = tocolor(0, 0, 0, 210)
			textColor = tocolor(255, 255, 255, 220)
			if (k ~= hoveredMenu) then
				bgColor = tocolor(0, 0, 0, 210)
				textColor = tocolor(255, 255, 255, 220)
			else
				bgColor = tocolor(255, 255, 255, 255)
				textColor = tocolor(0, 0, 0, 255)
			end
			dxDrawRectangle(panelX, currentY+(rowHeight*(k-1)), panelWidth, rowHeight, bgColor)
			dxDrawText(v[2], panelX+10*relX, currentY+(rowHeight*(k-1)), panelWidth+panelX+10*relX, rowHeight+currentY+(rowHeight*(k-1)), textColor, 0.45, chaletlondon, "left", "center")

			if (v[1] == "input") then
				if (v[5]) then
					text = passwordCode(v[3])
				else
					text = v[3]
				end

				dxDrawText(text, panelX+10*relX, currentY+(rowHeight*(k-1)), panelWidth+panelX-10*relX, rowHeight+currentY+(rowHeight*(k-1)), textColor, 0.45, chaletlondon, "right", "center")
			elseif (v[1] == "check") then
				textColor = tocolor(255, 255, 255, 255)
				if (k ~= hoveredMenu) then
					textColor = tocolor(255, 255, 255, 255)
				else
					textColor = tocolor(0, 0, 0, 255)
				end
				if (v[3]) then
					state = "✔"
				else
					state = "✘"
				end
				dxDrawText(state, panelX+10*relX, currentY+(rowHeight*(k-1)), panelWidth-20*relX+panelX+10*relX, rowHeight+currentY+(rowHeight*(k-1)), textColor, 0.55, chaletlondon, "right", "center")
			end
		end

		currentY = currentY+(rowHeight*#DutyPanelCategories[currentCategory]["subMenu"])
		dxDrawRectangle(panelX, currentY+3*relY, panelWidth, rowHeight, tocolor(0, 0, 0, 210))
		dxDrawImage(panelX, currentY+3*relY, panelWidth, rowHeight, "images/menunav.png")
	end
end

function typing (character)
	if (DutyPanelState) then
		v = DutyPanelCategories[currentCategory]["subMenu"][hoveredMenu]
		if (v) then
			if (v[1] == "input") then
				if (getValidKey(character)) then
					if (v[4] > string.len(v[3])) then
						v[3] = v[3] .. character
						playSoundEffect("buttonpressed")
					end
				end
			end
		end
	end
end

function cursorMove (x, y)
	currentY = panelY+80*relY+rowHeight
	for k, v in ipairs(DutyPanelCategories[currentCategory]["subMenu"]) do
		if (isMouseInPosition (panelX, currentY+(rowHeight*(k-1)), panelWidth, rowHeight)) then
			if (hoveredMenu ~= k) then
				hoveredMenu = k
				playSoundEffect("menunavigate")
			end
		end
	end
end

function key (key, state)
	if (DutyPanelState) then
		if (state) then
			v = DutyPanelCategories[currentCategory]["subMenu"][hoveredMenu]
			if (v) then
				if (v[1] == "input") then
					if (key) then
						if (key == "backspace") then
							if (string.len(v[3]) == 0) then
								hideDutyPanel ()
							end
							v[3] = backspace(v[3])
						elseif (key == "enter") then
							hoveredMenu = hoveredMenu + 1
							playSoundEffect("menunavigate")
						end
					end
				elseif (v[1] == "button") then
					if (key == "enter") then
						enterFunction()
					end
				elseif (v[1] == "check") then
					if (key == "enter") then
						enterFunction()
					end
				end
			end

			if (key == "arrow_d") then
				if (hoveredMenu < #DutyPanelCategories[currentCategory]["subMenu"]) then
					hoveredMenu = hoveredMenu + 1
				else
					hoveredMenu = 1
				end
				playSoundEffect("menunavigate")
			elseif (key == "arrow_u") then
				if (hoveredMenu > 1) then
					hoveredMenu = hoveredMenu - 1
				else
					hoveredMenu = #DutyPanelCategories[currentCategory]["subMenu"]
				end
				playSoundEffect("menunavigate")
			elseif (key == "backspace") then
				v = DutyPanelCategories[currentCategory]["subMenu"][hoveredMenu]
				if (v[1] ~= "input") then
					hideDutyPanel ()
				end
			end
		end
	end
end

function enterFunction (cursorUsed)
	if not cursorUsed then cursorUsed = false end
	ReportMenu = DutyPanelCategories[1]["subMenu"]
	-- registerMenu = DutyPanelCategories[2]["subMenu"]
	v = DutyPanelCategories[currentCategory]["subMenu"][hoveredMenu]
	if (v[1] == "button") then
	
		if (string.find(v[3], "NF")) then
			local categoryID = string.gsub(v[3], "NFtoPage", "")
			currentCategory = tonumber(categoryID)
			hoveredMenu = 1
			playSoundEffect("menuenter")
		elseif (v[3] == "Alii:Citizen") then
         triggerServerEvent("ZN-TrocarSkinLojaRoupaPolicia",localPlayer,localPlayer,5)
		 playSoundEffect("menuenter")
		elseif (v[3] == "Alii:Faction:PD") then
         triggerServerEvent("ZN-TrocarSkinLojaRoupaPolicia",localPlayer,localPlayer,4)
         triggerServerEvent("ZN-LojaRoupaTrocarPolicia",localPlayer,localPlayer,"Colete",1,1)
		 
		 
		 if getElementData(localPlayer,"ZN-Policia-Cargo") == "Police Officer" then
         triggerServerEvent("ZN-LojaRoupaTrocarPolicia",localPlayer,localPlayer,"Camisa",1,3)
         triggerServerEvent("ZN-LojaRoupaTrocarPolicia",localPlayer,localPlayer,"Calça",2,1)
		 elseif getElementData(localPlayer,"ZN-Policia-Cargo") == "Police First Class" then
		 triggerServerEvent("ZN-LojaRoupaTrocarPolicia",localPlayer,localPlayer,"Camisa",2,2)
         triggerServerEvent("ZN-LojaRoupaTrocarPolicia",localPlayer,localPlayer,"Calça",2,1)
		 elseif getElementData(localPlayer,"ZN-Policia-Cargo") == "Corporal" then
		 triggerServerEvent("ZN-LojaRoupaTrocarPolicia",localPlayer,localPlayer,"Camisa",1,4)
         triggerServerEvent("ZN-LojaRoupaTrocarPolicia",localPlayer,localPlayer,"Calça",2,2)
		 elseif getElementData(localPlayer,"ZN-Policia-Cargo") == "Sergeant" then
		 triggerServerEvent("ZN-LojaRoupaTrocarPolicia",localPlayer,localPlayer,"Camisa",2,4)
         triggerServerEvent("ZN-LojaRoupaTrocarPolicia",localPlayer,localPlayer,"Calça",2,2)
		 elseif getElementData(localPlayer,"ZN-Policia-Cargo") == "Lieutenant" then
		 triggerServerEvent("ZN-LojaRoupaTrocarPolicia",localPlayer,localPlayer,"Camisa",2,2)
         triggerServerEvent("ZN-LojaRoupaTrocarPolicia",localPlayer,localPlayer,"Calça",2,2)
		 elseif getElementData(localPlayer,"ZN-Policia-Cargo") == "Captain" then
		 triggerServerEvent("ZN-LojaRoupaTrocarPolicia",localPlayer,localPlayer,"Camisa",2,2)
         triggerServerEvent("ZN-LojaRoupaTrocarPolicia",localPlayer,localPlayer,"Calça",2,2)
		 elseif getElementData(localPlayer,"ZN-Policia-Cargo") == "Major" then
		 triggerServerEvent("ZN-LojaRoupaTrocarPolicia",localPlayer,localPlayer,"Camisa",2,3)
         triggerServerEvent("ZN-LojaRoupaTrocarPolicia",localPlayer,localPlayer,"Calça",2,2)
		 elseif getElementData(localPlayer,"ZN-Policia-Cargo") == "Deputy Chief" then
		 triggerServerEvent("ZN-LojaRoupaTrocarPolicia",localPlayer,localPlayer,"Camisa",2,5)
         triggerServerEvent("ZN-LojaRoupaTrocarPolicia",localPlayer,localPlayer,"Calça",2,1)
		 elseif getElementData(localPlayer,"ZN-Policia-Cargo") == "Chief of Police" then
		 triggerServerEvent("ZN-LojaRoupaTrocarPolicia",localPlayer,localPlayer,"Camisa",2,1)
         triggerServerEvent("ZN-LojaRoupaTrocarPolicia",localPlayer,localPlayer,"Calça",2,1)
		 end
		 
		 
         triggerServerEvent("ZN-LojaRoupaTrocarPolicia",localPlayer,localPlayer,"Tênis",1,1)
         triggerServerEvent("ZN-LojaRoupaTrocarPolicia",localPlayer,localPlayer,"Coldre",1,1)
         triggerServerEvent("ZN-LojaRoupaTrocarPolicia",localPlayer,localPlayer,"Fone",1,1)
         triggerServerEvent("ZN-LojaRoupaTrocarPolicia",localPlayer,localPlayer,"Distintivo",1,1)
         triggerServerEvent("ZN-LojaRoupaTrocarPolicia",localPlayer,localPlayer,"Cinto",1,1)
         triggerServerEvent("ZN-LojaRoupaTrocarPolicia",localPlayer,localPlayer,"Insignas",1,1)
		 playSoundEffect("menuenter")
		end
end
end
