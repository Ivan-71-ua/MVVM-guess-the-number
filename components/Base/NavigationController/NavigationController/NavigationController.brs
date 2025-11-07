sub init()
    m.top.observeField("change", "_onChildChanges")
    m.top.observeField("focusedChild", "_onFocusedChild")
    m._focusParking = m.top.findNode("focusParking")
end sub

sub _onChildChanges(event)
    change = event.getData()
    if change.Operation = "add"
        addedIndex = change.Index1
        addedChild = m.top.getChild(addedIndex)
        if addedChild.isSubtype("BaseNavigationScreen")
            addedChild.navigationController = m.top
        end if
    end if
end sub

sub _onFocusedChild()
    if m.top.hasFocus() then _setLastChildFocused()
end sub

sub _setLastChildFocused()
    lastChild = _getLastChild()
    if PAType().IsValid(lastChild)
        lastChild.setFocus(true)
    end if
end sub

function _getLastChild() as dynamic
    childCount = m.top.getChildCount()
    if childCount > 0
        lastChild = m.top.getChild(childCount - 1)
        return lastChild
    end if
    return invalid
end function

sub _focusParking()
    m._focusParking.setFocus(true)
end sub

sub showScreen(screen as object)
    _finishAnimation()

    if not screen.isSubtype("BaseNavigationScreen")
        throw {
            message: "Use NavigationController with components extended from: BaseNavigationScreen!"
        }
    end if

    _focusParking()
    if screen.isAnimated then _prepareScreenForAnmation(screen)
    m.top.appendChild(screen)
    screen.callFunc("screenWillAppear")
    if screen.isAnimated
        m._action = "onScreenShow"
        _animateScreen()
    else
        _finishLastScreenShow()
    end if
end sub

sub _prepareScreenForAnmation(screen as object)
    screen.opacity = 0
end sub

sub _finishLastScreenShow()
    _setLastChildFocused()
    lastChild = _getLastChild()
    lastChild.callFunc("screenDidAppear")
end sub

function popLastScreen() as boolean
    _finishAnimation()

    result = false
    screenCount = m.top.getChildCount()
    if screenCount > 2
        _focusParking()
        lastChild = _getLastChild()
        lastChild.callFunc("screenWillDisappear")
        if lastChild.isAnimated
            m._action = "onScreenRemove"
            _animateScreen()
        else
            _finishPopLastScreen()
        end if
        result = true
    end if

    return result
end function

sub _finishPopLastScreen()
    lastChild = _getLastChild()
    lastChild.callFunc("screenDidDisappear")
    m.top.removeChild(lastChild)
    _setLastChildFocused()
end sub

sub popToScreen(screen as object)
    _finishAnimation()

    screenIndex = _childIndex(screen)
    childCount = m.top.getChildCount()
    if screenIndex = -1 or screenIndex = childCount - 1 then return

    _removeScreenGroup(childCount - screenIndex - 2, screenIndex + 1)
    popLastScreen()
end sub

sub popToRootScreen()
    _finishAnimation()
    screensToRemoveCount = m.top.getChildCount() - 3
    if screensToRemoveCount > 0 then _removeScreenGroup(screensToRemoveCount, 2)
    popLastScreen()
end sub

sub _removeScreenGroup(screenToRemoveCount as integer, startPosition as integer)
    screensToRemove = m.top.getChildren(screenToRemoveCount, startPosition)
    for each screen in screensToRemove
        screen.callFunc("screenWillDisappear")
        screen.callFunc("screenDidDisappear")
        m.top.removeChild(screen)
    end for
end sub

sub _animateScreen()
    if m._animation = invalid
        m._animation = CreateObject("roSGNode", "Animation")
        m._animation.update({ duration: 0.3, easeFunction: "inOutCubic" })
        m._animation.observeField("state", "_onAnimationState")
    end if

    _configureAnimation()
    m._animation.control = PAControlAction().start
end sub

sub _onAnimationState(event as object)
    state = event.getData()
    if state = PAControlState().stopped
        if m._action = "onScreenShow"
            _finishLastScreenShow()
        else if m._action = "onScreenRemove"
            _finishPopLastScreen()
        end if
    end if
end sub

sub _configureAnimation()
    animationChildCount = m._animation.getChildCount()
    if animationChildCount > 0
        m._animation.removeChildrenIndex(animationChildCount, 0)
    end if

    screen = _getLastChild()
    animationType = CreateObject("roSGNode", "FloatFieldInterpolator")
    if m._action = "onScreenShow"
        fields = {
            key: [0, 1]
            keyValue: [0, 1]
            fieldToInterp: screen.id + ".opacity"
        }
    else if m._action = "onScreenRemove"
        fields = {
            key: [0, 1]
            keyValue: [1, 0]
            fieldToInterp: screen.id + ".opacity"
        }
    end if
    animationType.update(fields)
    m._animation.appendChild(animationType)
end sub

sub _finishAnimation()
    if PAType().IsValid(m._animation) and m._animation.state = PAControlAction().running
        m._animation.control = PAControlAction().finish
    end if
end sub

function _childIndex(child as object) as integer
    childIndex = -1
    childCount = m.top.getChildCount()
    if childCount > 0
        collection = m.top.getChildren(childCount, 0)
        for i = 0 to childCount - 1
            if collection[i].isSameNode(child)
                childIndex = i
                exit for
            end if
        end for
    end if
    return childIndex
end function

function OnKeyEvent(key, press) as boolean
    result = false
    if not press then return result
    if press and key = PARemoteKeys().Back and popLastScreen() then result = true
    return result
end function

