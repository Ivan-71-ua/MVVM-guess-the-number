sub AppLaunchComplete()
    scene = m.top.getScene()
    scene.signalBeacon("AppLaunchComplete")
end sub

sub EPGLaunchInitiate()
    scene = m.top.getScene()
    scene.signalBeacon("EPGLaunchInitiate")
end sub

sub EPGLaunchComplete()
    scene = m.top.getScene()
    scene.signalBeacon("EPGLaunchComplete")
end sub

sub AppDialogInitiate()
    scene = m.top.getScene()
    scene.signalBeacon("AppDialogInitiate")
end sub

sub AppDialogComplete()
    scene = m.top.getScene()
    scene.signalBeacon("AppDialogComplete")
end sub