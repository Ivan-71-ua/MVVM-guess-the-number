sub Main(args as object)
    showChannelSGScreen(args)
end sub

sub showChannelSGScreen(args as object)
    screen = CreateObject("roSGScreen")
    m.port = CreateObject("roMessagePort")
    screen.setMessagePort(m.port)
    scene = screen.CreateScene("MainScene")
    screen.show() ' vscode_rale_tracker_entry
    ' vscode_rdb_on_device_component_entry

    scene.callFunc("show", args)
    scene.observeField("exitApp", m.port)
    while(true)
        msg = wait(0, m.port)
        msgType = type(msg)
        if msgType = "roSGScreenEvent"
            if msg.isScreenClosed() then return
        else if msgType = "roSGNodeEvent" then
            field = msg.getField()
            if field = "exitApp" then
                return
            end if
        end if
    end while
end sub