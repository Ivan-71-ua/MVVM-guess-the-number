sub init()
    m.top.focusable = true
    m._focusedItemIndex = m.top.firstFocusedItemIndex
    m.top.observeField("focusedChild", "_onFocusedChild")
end sub

sub resetFocus()
    m._focusedItemIndex = m.top.firstFocusedItemIndex
    m._previousFocusedNode = invalid
end sub

sub _onFocusedChild(ev)
    focusedChild = ev.getData()
    if focusedChild = invalid then return
    if m._previousFocusedNode = invalid
        if m.top.isSameNode(focusedChild)
            if m.top.firstFocusedItemIndex <> 0 and m.top.firstFocusedItemIndex <= m.top.getChildCount() - 1
                m.top.getChild(m.top.firstFocusedItemIndex).setFocus(true)
                m._previousFocusedNode = m.top.getChild(m.top.firstFocusedItemIndex)
            else
                m._previousFocusedNode = _findFocusableChildAndFocus(m.top)
            end if
        else
            m._previousFocusedNode = focusedChild
        end if
    else if m.top.isSameNode(focusedChild)
        if _getChildIndex(m.top, m._previousFocusedNode) >= 0
            m._previousFocusedNode.setFocus(true)
        else
            m._previousFocusedNode = _findFocusableChildAndFocus(m.top)
        end if
    else
        m._previousFocusedNode = focusedChild
    end if
    if not m.top.isSameNode(m._previousFocusedNode) then m._focusedItemIndex = _getChildIndex(m.top, m._previousFocusedNode)
end sub

function _findFocusableChildAndFocus(parentNode)
    focusedChild = invalid
    for i = 0 to parentNode.getChildCount() - 1
        childNode = parentNode.getChild(i)
        if childNode.focusable then
            focusedChild = childNode
            focusedChild.setFocus(true)
            return focusedChild
        end if
    end for
    return focusedChild
end function

function _getChildIndex(parentNode, item)
    index = -1
    for i = 0 to parentNode.getChildCount() - 1
        if parentNode.getChild(i).isSameNode(item)
            return i
        end if
    end for
    return index
end function

function _getNextFocusedItemIndex(key)
    direction = ""
    if (m.top.layoutDirection = "vert" and key = PARemoteKeys().Up) or (m.top.layoutDirection = "horiz" and key = PARemoteKeys().Left)
        direction = "backward"
    else if (m.top.layoutDirection = "vert" and key = PARemoteKeys().Down) or (m.top.layoutDirection = "horiz" and key = PARemoteKeys().Right)
        direction = "forward"
    end if

    if direction = "forward"
        for i = m._focusedItemIndex + 1 to m.top.getChildCount() - 1
            if m.top.getChild(i).focusable then
                m._focusedItemIndex = i
                m.top.getChild(i).setFocus(true)
                return true
            end if
        end for
    else if direction = "backward"
        for i = m._focusedItemIndex - 1 to 0 step -1
            if m.top.getChild(i).focusable then
                m._focusedItemIndex = i
                m.top.getChild(i).setFocus(true)
                return true
            end if
        end for
    end if
    return false
end function

function _OnKeyEvent(key, press) as boolean
    result = false
    if press then return _getNextFocusedItemIndex(key)
    return result
end function

function OnKeyEvent(key, press) as boolean
    return _OnKeyEvent(key, press)
end function