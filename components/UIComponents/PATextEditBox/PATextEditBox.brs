sub init()
    _initLabelNode()
    m.top.observeField("focusedChild", "_onTopFocusedChild")
end sub

sub _initLabelNode()
    m._label = _findLabel()
    if m._label <> invalid
        m._label.vertAlign = "center"
    end if
end sub

function _findLabel() as dynamic
    childCount = m.top.getChildCount()
    children = m.top.getChildren(childCount, 0)

    for each child in children
        if child.isSubtype("Label")
            return child
        end if
    end for

    return invalid
end function

sub _onTopFocusedChild()
    if not m.top.enabledManualFocusStateSetting
        if m.top.hasFocus()
            _setFocusedState()
        else
            _setUnfocusedState()
        end if
    end if
end sub

sub _onManualFocusState()
    if m.top.enabledManualFocusStateSetting
        if m.top.manualFocusState
            _setFocusedState()
        else
            _setUnfocusedState()
        end if
    end if
end sub

sub _setFocusedState()
    _onFocusedFontUri()
    _onFocusedFontSize()
    _onFocusedBackgroundPosterUri()
    _onFocusedTextColor()
    _onFocusedHintTextColor()
end sub

sub _setUnfocusedState()
    _onUnfocusedFontUri()
    _onUnfocusedFontSize()
    _onUnfocusedBackgroundPosterUri()
    _onUnfocusedTextColor()
    _onUnfocusedHintTextColor()
end sub
' ----------------------------------- Focused state ------------------------------------------------------
sub _onFocusedFontUri()
    if m.top.focusedFontUri <> ""
        m.top.fontUri = m.top.focusedFontUri
        _alignLabel()
    end if
end sub

sub _onFocusedFontSize()
    if m.top.focusedFontSize > 0
        m.top.fontSize = m.top.focusedFontSize
        _alignLabel()
    end if
end sub

sub _onFocusedBackgroundPosterUri()
    if m.top.focusedBackgroundPosterUri <> ""
        m.top.backgroundUri = m.top.focusedBackgroundPosterUri
    end if
end sub

sub _onFocusedTextColor()
    m.top.textColor = m.top.focusedTextColor
end sub

sub _onFocusedHintTextColor()
    m.top.hintTextColor = m.top.focusedHintTextColor
end sub
' ----------------------------------- Unfocused state ------------------------------------------------------
sub _onUnfocusedFontUri()
    if m.top.unfocusedFontUri <> ""
        m.top.fontUri = m.top.unfocusedFontUri
        _alignLabel()
    end if
end sub

sub _onUnfocusedFontSize()
    if m.top.unfocusedFontSize > 0
        m.top.fontSize = m.top.unfocusedFontSize
        _alignLabel()
    end if
end sub

sub _onUnfocusedBackgroundPosterUri()
    if m.top.unfocusedBackgroundPosterUri <> ""
        m.top.backgroundUri = m.top.unfocusedBackgroundPosterUri
    end if
end sub

sub _onUnfocusedTextColor()
    m.top.textColor = m.top.unfocusedTextColor
end sub

sub _onUnfocusedHintTextColor()
    m.top.hintTextColor = m.top.unfocusedHintTextColor
end sub
' ------------------------------------ Align label ------------------------------------------------------------------------
sub _alignLabel()
    if m._label <> invalid
        labelLocalRectangle = m._label.localBoundingRect()
        componentLocalRectangle = m.top.localBoundingRect()
        m._label.translation = [(componentLocalRectangle.width - labelLocalRectangle.width) / 2, (componentLocalRectangle.height - labelLocalRectangle.height) / 2]
    end if
end sub
' ------------------------------------ Input section ------------------------------------------------------------------------
sub _onTopSelected()
    if m.top.keyboardDialog <> invalid
        m.top.keyboardDialog.text = m.top.text
        m.top.keyboardDialog.ObserveField("buttonSelected", "_onKeyboardButtonSelected")

        m._mainScene = m.top.getScene()
        m._mainScene.dialog = m.top.keyboardDialog
    end if
end sub

sub _onKeyboardButtonSelected(event as object)
    buttonPressed = event.getData()

    if buttonPressed = 0 then
        m.top.text = m._mainScene.dialog.text
        m._mainScene.dialog.close = true
    else if buttonPressed = 1 then
        m._mainScene.dialog.close = true
    end if

    m._mainScene.dialog.unObserveField("buttonSelected")
    m._mainScene.dialog = invalid
    m._mainScene = invalid
end sub

function onKeyEvent(key as string, press as boolean) as boolean
    handled = false
    if press then
        if key = "OK"
            m.top.selected = not m.top.selected
            handled = true
        end if
    end if
    return handled
end function

