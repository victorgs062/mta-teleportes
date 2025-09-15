local screen = {guiGetScreenSize()} local x, y = (screen[1]/1920), (screen[2]/1080) 
local select = 0 
local tick = {} 
local edits = {} 
local font = dxCreateFont('files/fonts/Inter-Medium.ttf', 13) 
local maxLinhas = 7 
local proximaPagina = 0

setDevelopmentMode(true)
local posBarras = {
    {x * 738, y * 337, x * 444, y * 58}, 
    {x * 738, y * 399, x * 444, y * 59}, 
	{x * 738, y * 460, x * 444, y * 58}, 
	{x * 738, y * 522, x * 444, y * 57}, 
	{x * 738, y * 583, x * 444, y * 58}, 
	{x * 738, y * 645, x * 444, y * 57}, 
	{x * 738, y * 706, x * 444, y * 58}, 
}

local posText = { 
    {x * 756, y * 337, x * 309, y * 58}, 
    {x * 756, y * 399, x * 309, y * 59}, 
	{x * 756, y * 460, x * 309, y * 58}, 
	{x * 756, y * 522, x * 309, y * 57}, 
	{x * 756, y * 583, x * 309, y * 58}, 
	{x * 756, y * 645, x * 309, y * 57}, 
	{x * 756, y * 706, x * 309, y * 58}, 
}

local posIcon = {
    {x * 1142, y * 353, x * 25, y * 25}, 
    {x * 1142, y * 415, x * 25, y * 25}, 
	{x * 1142, y * 476, x * 25, y * 25}, 
	{x * 1142, y * 538, x * 25, y * 25}, 
	{x * 1142, y * 599, x * 25, y * 25}, 
	{x * 1142, y * 661, x * 25, y * 25}, 
	{x * 1142, y * 722, x * 25, y * 25}, 
}

function dxDraw()
    local alpha = interpolateBetween(0, 0, 0, 255, 0, 0, ((getTickCount() - tick[1]) / 1000), 'Linear')
    dxDrawRectangle(x * 0, y * 0, x * 1920, y * 1080, tocolor(0, 0, 0, alpha/2), false)
	dxDrawImage(x * 718, y * 269, x * 485, y * 541, 'files/img/painel.png', 0, 0, 0, tocolor(255, 255, 255, alpha))
	dxDrawText("Painel de Teleportes", x * 741, y * 281, x * (339+741), y * (51+281), tocolor(145, 145, 135, alpha), 1, font, 'left', 'center', false, false, false, true, false)
	linha = 0
    for i, v in ipairs(config['locais']) do 
        if (i > proximaPagina and linha < maxLinhas) then
            linha = linha + 1 
			dxDrawImage(posBarras[linha][1], posBarras[linha][2], posBarras[linha][3], posBarras[linha][4], 'files/img/barra.png', 0, 0, 0, tocolor(255, 255, 255, alpha))
			dxDrawImage(posIcon[linha][1], posIcon[linha][2], posIcon[linha][3], posIcon[linha][4], 'files/img/icone.png', 0, 0, 0, isMouseInPosition(posBarras[linha][1], posBarras[linha][2], posBarras[linha][3], posBarras[linha][4]) and tocolor(100,172,114, alpha) or tocolor(129, 129, 129, alpha))
			dxDrawText(v[1], posText[linha][1], posText[linha][2], posText[linha][3] + posText[linha][1], posText[linha][4] + posText[linha][2], isMouseInPosition(posBarras[linha][1], posBarras[linha][2], posBarras[linha][3], posBarras[linha][4]) and tocolor(100,172,114, alpha) or tocolor(129, 129, 129, alpha), 1.00, font, 'left', 'center', false, false, false, true, false)
        end
    end
end

addEventHandler('onClientClick', root, 
    function(b, s)
        if (b == 'left') and   (s == 'down') then 
            if isEventHandlerAdded('onClientRender', root, dxDraw) then 
			if isMouseInPosition(x * 508, y * 579, x * 350, y * 16) then         
					triggerEvent('printWarps', localPlayer)
                else
                    linha = 0
                    for i, v in ipairs(config['locais']) do 
                        if (i > proximaPagina and linha < maxLinhas) then
                            linha = linha + 1 
                            if isMouseInPosition(posBarras[linha][1], posBarras[linha][2], posBarras[linha][3], posBarras[linha][4]) then 
                                select = i 
								triggerServerEvent('playerWarps', localPlayer, localPlayer, config['locais'][select][2], config['locais'][select][3], config['locais'][select][4], config['locais'][select][5])
                                return 
                            end
                        end
                    end
                end 
            end
        end
    end
)

--function OpenBind()
--	triggerEvent('printWarps', localPlayer)
--end
--bindKey(config['Tecla Painel'], "down", OpenBind)

function OpenComando()
    triggerEvent('printWarps', localPlayer)
end
addCommandHandler(config['Comando Painel'], OpenComando)

bindKey('backspace', 'down', 
    function()
        if isEventHandlerAdded('onClientRender', root, dxDraw) then 
            triggerEvent('printWarps', localPlayer)
        end
    end
)

addEvent('printWarps', true)
addEventHandler('printWarps', root, 
    function()
        if not isEventHandlerAdded('onClientRender', root, dxDraw) then 
            tick[1] = getTickCount()
            addEventHandler('onClientRender', root, dxDraw)
            showCursor(true)
        else 
            removeEventHandler('onClientRender', root, dxDraw)
            showCursor(false)
        end
    end
)

bindKey('mouse_wheel_up', 'down', function()
    if isEventHandlerAdded('onClientRender', root, dxDraw) then 
        if(proximaPagina > 0) then
            proximaPagina = proximaPagina - 1
        end
    end
end)

bindKey('mouse_wheel_down', 'down', function()
    if isEventHandlerAdded('onClientRender', root, dxDraw) then
        proximaPagina = proximaPagina + 1
        if (proximaPagina > #config['locais'] - maxLinhas) then
            proximaPagina = #config['locais'] - maxLinhas
        end
    end
end)

function isEventHandlerAdded( sEventName, pElementAttachedTo, func )
    if type( sEventName ) == 'string' and isElement( pElementAttachedTo ) and type( func ) == 'function' then
        local aAttachedFunctions = getEventHandlers( sEventName, pElementAttachedTo )
        if type( aAttachedFunctions ) == 'table' and #aAttachedFunctions > 0 then
            for i, v in ipairs( aAttachedFunctions ) do
                if v == func then
                    return true
                end
            end
        end
    end
    return false
end

function isMouseInPosition(x,y,w,h)
	if isCursorShowing() then
		local sx,sy = guiGetScreenSize()
		local cx,cy = getCursorPosition()
		local cx,cy = (cx*sx),(cy*sy)
		if (cx >= x and cx <= x+w) and (cy >= y and cy <= y+h) then
			return true
		end
	end
end