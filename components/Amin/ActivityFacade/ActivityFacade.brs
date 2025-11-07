sub init()
    m._spinner = m.top.findNode("spinner")
    m._animation = m.top.findNode("animation")
    m._interpolator = m.top.findNode("interpolator")

    m._animation.observeField("state", "_onAnimationState")
    m._originalAnimationDuration = m._animation.duration

    m._spinner.poster.uri = "pkg:/images/common/loader.png"

    m.top.focusable = true
end sub

sub _onBusyPoster()
    m._spinner.poster.uri = m.top.busyPoster
end sub

sub _onControl()
    if m.top.control = PAControlAction().start
        _startLogic()
    else if m.top.control = PAControlAction().stop
        _stopLogic()
    end if
end sub

sub _startLogic()
    m.top.state = PAControlState().running
    m._focusedNode = _getFocusedNode(m.top.getScene())
    m.top.setFocus(true)

    m._interpolator.keyValue = [0, 1]
    m._animation.control = PAControlAction().start
end sub

sub _stopLogic()
    if m.top.delayTime > 0
        if PAType().IsInvalid(m.timer)
            m.timer = CreateObject("roSGNode", "Timer")
            m.timer.observeField("fire", "_finishAnimation")
        end if
        m.timer.duration = m.top.delayTime
        m.timer.control = PAControlAction().start
        return
    end if
    _finishAnimation()
end sub

sub _finishAnimation()
    if m._interpolator.fraction < 1
        m._animation.duration = m._animation.duration * m._interpolator.fraction
    end if
    m._interpolator.keyValue = [m._interpolator.fraction, 0]
    m._animation.control = PAControlAction().start
end sub

sub _onAnimationState()
    if m._animation.state = PAControlState().stopped and m.top.control = PAControlAction().stop
        m._animation.duration = m._originalAnimationDuration
        m._focusedNode.setFocus(true)
        m.top.state = PAControlState().stopped
    end if
end sub

function _getFocusedNode(startNode as object) as object
    nodeOnFocus = invalid
    if startNode.hasFocus()
        return startNode
    else
        startNodeChildCount = startNode.getChildCount()
        for each subChild in startNode.getChildren(startNodeChildCount, 0)
            if subChild.isInFocusChain() = true then
                nodeOnFocus = _getFocusedNode(subChild)
                exit for
            end if
        end for
    end if
    return nodeOnFocus
end function

function onKeyEvent(key as string, press as boolean) as boolean
    return true
end function