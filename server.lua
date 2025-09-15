addEvent('playerWarps', true)
addEventHandler('playerWarps', root,  
    function(player, pos, dimensao, interior, tag)
		if ((geTag(player, tag))) then
			removePedFromVehicle(player)
			triggerClientEvent(player, 'printWarps', player)
			setElementDimension(player, dimensao)
			setElementInterior(player, interior)
			setElementPosition(player, unpack(pos))
		else
			geral.sNotify(player, "Ops, checamos que voce nao pertence a acl "..tag, "error")
		end
    end
)

geTag = function(player, acl)
    if ((getElementType(player) == 'player')) then
        if ((aclGetGroup(acl))) then
            if (isObjectInACLGroup('user.'..getAccountName(getPlayerAccount(player)), aclGetGroup(acl))) then
                return true
            end
        end
    end
    return false
end;