sub init()
    _initSubviews()
end sub

sub Show(args as object)
    AppLaunchComplete()

    if IsDeepLinking(args)
        SaveDeepLinkingToPerform(args)
    end if
    m.top.SetFocus(true)
end sub

sub _initSubviews()

end sub

function showLoadingIndicator(showIndicator as boolean)
    if showIndicator
        if PAType().IsInvalid(m._activityFacade) or not m._activityFacade.isSubtype("ActivityFacade")
            m._activityFacade = CreateObject("roSGNode", "ActivityFacade")
            m.top.appendChild(m._activityFacade)
        end if
        m._activityFacade.control = PAControlAction().start
    else
        if PAType().IsValid(m._activityFacade) and m._activityFacade.isSubtype("ActivityFacade")
            m._activityFacade.observeField("state", "_onActivityFacadeStateChange")
            m._activityFacade.control = PAControlAction().stop
        end if
    end if
end function

sub _onActivityFacadeStateChange()
    if m._activityFacade.state = PAControlState().stopped
        m._activityFacade.unobserveField("state")
        m.top.removeChild(m._activityFacade)
        m._activityFacade = invalid
    end if
end sub

function onKeyEvent(key as string, press as boolean) as boolean
    ? ">>> MainScene: onKeyEvent("key", "press")"
    result = false
    if not press then return result
    return result
end function