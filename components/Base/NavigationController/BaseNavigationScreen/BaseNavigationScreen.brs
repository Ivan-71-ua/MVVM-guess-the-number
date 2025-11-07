sub init()
    m.top.id = _getUID()
    m.top.focusable = true
end sub

sub screenWillAppear()

end sub

sub screenDidAppear()

end sub

sub screenWillDisappear()

end sub

sub screenDidDisappear()

end sub

sub pop()
    if m.top.navigationController = invalid then return
    m.top.navigationController.callFunc("popLastScreen")
end sub

sub popTo(screen as object)
    if m.top.navigationController = invalid then return
    m.top.navigationController.callFunc("popToScreen", screen)
end sub

sub popToRoot()
    if m.top.navigationController = invalid then return
    m.top.navigationController.callFunc("popToRootScreen")
end sub

sub show(screen as object)
    if m.top.navigationController = invalid then return
    m.top.navigationController.callFunc("showScreen", screen)
end sub

function _getUID() as string
    return _getRandomHexString(4) + "-" + _getRandomHexString(4)
end function

function _getRandomHexString(length as integer) as string
    hexChars = "0123456789ABCDEF"
    hexString = ""
    for i = 1 to length
        hexString = hexString + hexChars.Mid(Rnd(16) - 1, 1)
    next
    return hexString
end function