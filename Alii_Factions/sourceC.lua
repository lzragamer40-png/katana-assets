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


local dutyState = false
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

local dutyCategories = {
	[1] = {
		["categoryName"] = "Boss Action",
		["subMenu"] = {
			[1] = {"button", "Member List", "list"},
			[2] = {"button", "Invite Member", "NFtoPage3"},
			[3] = {"button", "Edit Member", "NFtoPage4"},
		}
	},
	[2] = {
		["categoryName"] = "Member List",
		["subMenu"] = {
		[1] = {"button", "Member List", "list"},
		}
	},
	[3] = {
		["categoryName"] = "Member List",
		["subMenu"] = {
		[1] = {"input", "ID : ", "", 20, false},
		[2] = {"button", "Invite Member", "invite:send"},
		}
	},

}

-- outputChatBox(dutyCategories[1]["subMenu"][1][1])

-- addCommandHandler("aaa",function()
-- for k,v in ipairs(getElementsByType("player")) do
-- ddd = k + 1
 -- dutyCategories[1]["subMenu"][ddd] = {"button", getPlayerName(v):gsub("_"," ").." ("..getElementData(v,"ID")..")", "offduty"}
-- end
-- end)

addEvent("Alii:TableInsertData",true)
addEventHandler("Alii:TableInsertData",root,function(id,text)
 dutyCategories[2]["subMenu"][id] = {"button", text, "ddd"}
end)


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
addEvent("notif",true)
addEventHandler("notif",root,createNotification)

local memlist = createMarker(2033.4091796875,-1377.3701171875,17.35156252-0.95, "cylinder", 1, 255,0,0, 50)
local memlist2 = createMarker(-33.7626953125,-1123.96875,1.1624999046326-0.95, "cylinder", 1, 255,0,0, 50)
setElementData(memlist, "ZN-Grupo","Paramédico")
setElementData(memlist2, "ZN-Grupo","Mecânico")
-- setElementDimension(duty, 1)
-- setElementInterior(duty, 0)



-- add

function showduty (hitelement)
if hitelement == localPlayer then
-- if getElementData(hitelement, "ZN-Grupo") ~= getElementData(source, "ZN-Grupo") then return end
	if dutyState then return end
	-- triggerServerEvent("Alii:GetData",localPlayer,getElementData(hitelement, "ZN-Grupo"))

	dutyState = true
	showChat(false)
	fadeCamera(true)
	showCursor(true)
	guiSetInputMode("no_binds")
	guiSetInputEnabled(true)
	currentCategory  = 1
	hoveredMenu = 1
	
	addEventHandler("onClientRender", root, render)
	addEventHandler ("onClientCharacter", root, typing)
	addEventHandler("onClientKey", root, key)
	addEventHandler("onClientCursorMove", root, cursorMove)
	addEventHandler ("onClientClick", root, cursorClick)


end
end

addEventHandler("onClientMarkerHit",root,function(hitelement)
if source == memlist or source == memlist2 then
if hitelement == localPlayer then
 triggerServerEvent("Alii:ShowMemberList",hitelement)
end
end
end)

addEvent("Alii:ShowMemberList",true)
addEventHandler("Alii:ShowMemberList",root,function(ply)
showduty(ply)
end)




function hideduty ()
	if not dutyState then return end

    if tonumber(currentCategory) > 1 then
		 hoveredMenu = 1
next_page = 0
	 currentCategory = currentCategory - 1
	return
	end
	dutyState = false
	removeEventHandler("onClientRender", root, render)
	removeEventHandler("onClientCharacter", root, typing)
	removeEventHandler("onClientKey", root, key)
	removeEventHandler("onClientCursorMove", root, cursorMove)
	removeEventHandler ("onClientClick", root, cursorClick)
	showCursor(false)
	guiSetInputMode("allow_binds")
	guiSetInputEnabled(false)
	showChat(true)


end


function cursorClick(bt,st)
if bt ~= "left"or st ~="down" then return end
 enterFunction()
end

next_page = 0
linha = 0



function render ()
	if (dutyState) then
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

		dxDrawText(utf8.upper(dutyCategories[currentCategory]["categoryName"]), panelX+10*relX, panelY+80*relY, panelWidth+panelX+10*relX, rowHeight+panelY+80*relY, tocolor(53, 76, 115, 255), 0.5, chaletlondon, "left", "center")
		dxDrawText(""..hoveredMenu.."/"..#dutyCategories[currentCategory]["subMenu"].."", panelX+10*relX, panelY+80*relY, panelWidth+panelX-10*relX, rowHeight+panelY+80*relY, tocolor(53, 76, 115, 255), 0.5, chaletlondon, "right", "center")

 meghdar = 82
 meghdar2 = 67

		currentY = panelY+relY+rowHeight-10
		linha = 0
		for k, v in ipairs(dutyCategories[currentCategory]["subMenu"]) do
		if (tonumber(k) > next_page and linha < 10) then
		 meghdar = meghdar + 35
 meghdar2 = meghdar2 + 35
		linha = linha + 1
			bgColor = tocolor(0, 0, 0, 210)
			textColor = tocolor(255, 255, 255, 220)
			if (k ~= hoveredMenu) then
				bgColor = tocolor(0, 0, 0, 210)
				textColor = tocolor(255, 255, 255, 220)
			else
				bgColor = tocolor(255, 255, 255, 255)
				textColor = tocolor(0, 0, 0, 255)
			end
			dxDrawRectangle(panelX, currentY+meghdar2, panelWidth, rowHeight, bgColor)
			lastmarkk = currentY+meghdar2
			dxDrawText(v[2], panelX+10*relX, currentY+meghdar, panelWidth+panelX+10*relX, currentY+meghdar, textColor, 0.45, chaletlondon, "left", "center",nil,nil,nil,true)
            if isMouseInPosition (panelX, currentY+meghdar2, panelWidth, rowHeight) then
			 hoveredMenu = k
			end
			if (v[1] == "input") then
				if (v[5]) then
					text = passwordCode(v[3])
				else
					text = v[3]
				end

				dxDrawText(text, panelX+10*relX, currentY+(rowHeight*(k-1))+meghdar, panelWidth+panelX-10*relX, rowHeight+currentY+(rowHeight*(k-1))+meghdar, textColor, 0.45, chaletlondon, "right", "center",nil,nil,nil,true)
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
				dxDrawText(state, panelX+10*relX, currentY+(rowHeight*(k-1)), panelWidth-20*relX+panelX+10*relX, rowHeight+currentY+(rowHeight*(k-1)), textColor, 0.55, chaletlondon, "right", "center",nil,nil,nil,true)
			end
			end
		end

		currentY = currentY+(rowHeight*#dutyCategories[currentCategory]["subMenu"])
		dxDrawRectangle(panelX, lastmarkk+35, panelWidth, rowHeight, tocolor(0, 0, 0, 255))
		dxDrawImage(panelX, lastmarkk+35, panelWidth, rowHeight, "images/menunav.png")
	end
end

function typing (character)
	if (dutyState) then
		v = dutyCategories[currentCategory]["subMenu"][hoveredMenu]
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
	-- currentY = panelY+80*relY+rowHeight
	-- linha = 0
	-- for k, v in ipairs(dutyCategories[currentCategory]["subMenu"]) do
		-- if (isMouseInPosition (panelX, currentY+(rowHeight*(k-1)), panelWidth, rowHeight)) then
		-- linha = linha + 1
			-- if (hoveredMenu ~= k) then
			-- if (linha <= 9 ) then
				-- hoveredMenu = k
				-- playSoundEffect("menunavigate")
			-- end
			-- end
		-- end
	-- end
end

function key (key, state)
	if (dutyState) then
		if (state) then
			v = dutyCategories[currentCategory]["subMenu"][hoveredMenu]
			if (v) then
				if (v[1] == "input") then
					if (key) then
						if (key == "backspace") or key == "mouse2" then
							if (string.len(v[3]) == 0) then
								hideduty ()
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

			if (key == "mouse_wheel_down") or key == "arrow_d"  then
			
			
									if linha <= 9 then return end
		
            next_page = next_page + 1
		-- end
			
				if (hoveredMenu < #dutyCategories[currentCategory]["subMenu"]) then
					hoveredMenu = hoveredMenu + 1
					
				else
					-- hoveredMenu = 1
				end
				

				
				playSoundEffect("menunavigate")
			elseif (key == "mouse_wheel_up") or key == "arrow_u" then
			
			
			            if (next_page > 0) then
                next_page = next_page - 1
            end
			
			

			

			
			
			
				if (hoveredMenu > 1) then
					hoveredMenu = hoveredMenu - 1
				else
					-- hoveredMenu = #dutyCategories[currentCategory]["subMenu"]
				end
				playSoundEffect("menunavigate")
						elseif (key == "arrow_d") then
				if (hoveredMenu < #ReportPanelCategories[currentCategory]["subMenu"]) then
					hoveredMenu = hoveredMenu + 1
				else
					hoveredMenu = 1
				end
				playSoundEffect("menunavigate")
			elseif (key == "arrow_u") then
				if (hoveredMenu > 1) then
					hoveredMenu = hoveredMenu - 1
				else
					hoveredMenu = #ReportPanelCategories[currentCategory]["subMenu"]
				end
				playSoundEffect("menunavigate")
			elseif (key == "backspace") or key == "mouse2" then
				v = dutyCategories[currentCategory]["subMenu"][hoveredMenu]
				if (v[1] ~= "input") then
					hideduty ()
				end
			end
		end
	end
end



function enterFunction (cursorUsed)

	if not cursorUsed then cursorUsed = false end
	ReportMenu = dutyCategories[1]["subMenu"]
	registerMenu = dutyCategories[2]["subMenu"]
	v = dutyCategories[currentCategory]["subMenu"][hoveredMenu]
	if (v[1] == "button") then
	
		if (string.find(v[3], "NF")) then
			local categoryID = string.gsub(v[3], "NFtoPage", "")
			currentCategory = tonumber(categoryID)
			hoveredMenu = 1
			playSoundEffect("menuenter")
		elseif (v[3] == "list") then
		local categoryID = 2
hoveredMenu = 1
playSoundEffect("menuenter")
currentCategory = tonumber(categoryID)
-- setTimer(function()
triggerServerEvent("Alii:GetData",localPlayer,getElementData(localPlayer, "ZN-Grupo"))
-- end,500,1)

		end
		end
          

end

