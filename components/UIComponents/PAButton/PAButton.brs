sub init()
    _initVariables()
    _initObservers()
    _redrawButton()
    _onButtonFocus()
    m.top.focusable = "true"
end sub

sub _initVariables()
    m._backgroundPoster = m.top.findNode("backgroundPoster")

    m._icon = invalid
    m._label = invalid
    m._iconHeight = 0
    m._iconWidth = 0
    m._labelHeight = 0
    m._labelWidth = 0
end sub

sub _initObservers()
    m.top.observeField("focusedChild", "_onButtonFocus")
end sub

sub _onButtonFocus()
    _updateBackgroundPoster()
    _updateIcon()
    _updateLabel()
end sub
' ========================================================================================================
sub _updateBackgroundPoster()
    if m._backgroundPoster <> invalid then
        m._backgroundPoster.update({ uri: _getBackgroundUri(), blendColor: _getBackgroundBlendColor() })
    end if
end sub

sub _updateIcon()
    if m._icon <> invalid then
        m._icon.update({ uri: _getIconUri(), blendColor: _getIconBlendColor() })
    end if
end sub

sub _updateLabel()
    if m._label <> invalid then
        m._label.update({ color: _getLableColor() })
    end if
end sub

function _getBackgroundUri() as string
    if m.top.hasFocus() then
        return m.top.buttonUriFocused
    else
        return m.top.buttonUriUnfocused
    end if
end function

function _getBackgroundBlendColor() as integer
    if m.top.hasFocus() then
        return m.top.buttonBlendColorFocused
    else
        return m.top.buttonBlendColorUnfocused
    end if
end function

function _getLableColor() as integer
    if m.top.textColor <> -1 then
        return m.top.textColor
    else
        if m.top.hasFocus() then
            return m.top.textColorFocused
        else
            return m.top.textColorUnfocused
        end if
    end if
end function

function _getIconUri() as string
    if m.top.iconUri <> "" and m.top.iconUri <> invalid then
        return m.top.iconUri
    else
        if m.top.hasFocus() then
            return m.top.iconUriFocused
        else
            return m.top.iconUriUnfocused
        end if
    end if
end function

function _getIconBlendColor() as integer
    if m.top.hasFocus() then
        return m.top.iconBlendColorFocused
    else
        return m.top.iconBlendColorUnfocused
    end if
end function
' ========================================================================================================
sub _initIcon()
    if m._icon = invalid then
        m._icon = CreateObject("roSGNode", "Poster")
        m._icon.setFields({
            width: m.top.iconWidth
            height: m.top.iconHeight
        })
        m._backgroundPoster.AppendChild(m._icon)

        m._iconHeight = m.top.iconHeight
        m._iconWidth = m.top.iconWidth
    end if
end sub

sub _initLabel()
    if m._label = invalid then
        m._label = CreateObject("roSGNode", "Label")
        m._label.setFields({
            wrap: true
            text: m.top.text
            horizAlign: m.top.textHorizAlign
            lineSpacing: m.top.lineSpacing
        })

        m._label.color = _getLableColor()
        m._label.font.size = m.top.fontSize
        m._label.font.uri = m.top.fontUri

        m._backgroundPoster.AppendChild(m._label)
    end if
end sub

sub _redrawButton()
    m._backgroundPoster.width = m.top.width
    if m.top.layoutDirection = "horiz"
        contentHeight = _maxOfThree(m.top.minHeight - 2 * m.top.padding[1], m._iconHeight, m._labelHeight)
    else if m.top.layoutDirection = "vert"
        contentHeight = _maxOfThree(m.top.minHeight - 2 * m.top.padding[1], m._iconHeight + m._labelHeight + m.top.itemSpacing, m._labelHeight)
    end if
    m._backgroundPoster.height = contentHeight + 2 * m.top.padding[1]
    _setItemsTranslations()
end sub

sub _defineLabelGeometry()
    if m.top.layoutDirection = "horiz"
        if m._icon <> invalid then
            m._label.width = m.top.width - 2 * m.top.padding[0] - m.top.iconWidth - m.top.itemSpacing
        else
            m._label.width = m.top.width - 2 * m.top.padding[0]
        end if
    else if m.top.layoutDirection = "vert"
        m._label.width = m.top.width - 2 * m.top.padding[0]
    end if
    labelLocalBoundingRect = m._label.localBoundingRect()
    m._labelHeight = labelLocalBoundingRect.height
    m._labelWidth = labelLocalBoundingRect.width
end sub

sub _setItemsTranslations()
    if m.top.layoutDirection = "horiz"
        if m._icon <> invalid and m._label <> invalid then
            if m.top.iconLabelOrder = "IconToLable" then
                m._icon.translation = [m.top.padding[0], (m._backgroundPoster.height - m._iconHeight) / 2]
                m._label.translation = [m.top.padding[0] + m._iconWidth + m.top.itemSpacing, (m._backgroundPoster.height - m._labelHeight) / 2]
            else if m.top.iconLabelOrder = "LableToIcon" then
                m._label.translation = [m.top.padding[0], (m._backgroundPoster.height - m._labelHeight) / 2]
                m._icon.translation = [m.top.padding[0] + m._labelWidth + m.top.itemSpacing, (m._backgroundPoster.height - m._iconHeight) / 2]
            end if
        else if m._icon = invalid and m._label <> invalid then
            m._label.translation = [m.top.padding[0], (m._backgroundPoster.height - m._labelHeight) / 2]
        else if m._icon <> invalid and m._label = invalid then
            if m.top.iconHorizAlign = "left" then m._icon.translation = [m.top.padding[0], (m._backgroundPoster.height - m._iconHeight) / 2]
            if m.top.iconHorizAlign = "center" then m._icon.translation = [(m._backgroundPoster.width - m._iconWidth) / 2, (m._backgroundPoster.height - m._iconHeight) / 2]
            if m.top.iconHorizAlign = "right" then m._icon.translation = [m._backgroundPoster.width - m._iconWidth - m.top.padding[0], (m._backgroundPoster.height - m._iconHeight) / 2]
        end if
    else if m.top.layoutDirection = "vert"
        iconHorizTranslation = 0
        if m._icon <> invalid
            if m.top.iconHorizAlign = "left" then iconHorizTranslation = m.top.padding[0]
            if m.top.iconHorizAlign = "center" then iconHorizTranslation = (m._backgroundPoster.width - m._iconWidth) / 2
            if m.top.iconHorizAlign = "right" then iconHorizTranslation = m._backgroundPoster.width - m._iconWidth - m.top.padding[0]
        end if
        if m._icon <> invalid and m._label <> invalid
            if m.top.iconLabelOrder = "IconToLable" then
                m._icon.translation = [iconHorizTranslation, m.top.padding[1]]
                m._label.translation = [m.top.padding[0], m.top.padding[1] + m._iconHeight + m.top.itemSpacing]
            else if m.top.iconLabelOrder = "LableToIcon" then
                m._label.translation = [m.top.padding[0], m.top.padding[1]]
                m._icon.translation = [iconHorizTranslation, m.top.padding[1] + m._labelHeight + m.top.itemSpacing]
            end if
        else if m._icon = invalid and m._label <> invalid then
            m._label.translation = [m.top.padding[0], m.top.padding[1]]
        else if m._icon <> invalid and m._label = invalid then
            m._icon.translation = [iconHorizTranslation, m.top.padding[1]]
        end if

    end if
end sub

sub _redrawButtonAtLable()
    if m._label <> invalid then _defineLabelGeometry()
    _redrawButton()
end sub

' ============================== onChange functions =================================================================
sub _onWidth()
    if m.top.width > 0 then
        _redrawButtonAtLable()
    end if
end sub

sub _onMinHeight()
    if m.top.minHeight > 0 then
        _redrawButton()
    end if
end sub

sub _onPadding()
    _redrawButtonAtLable()
end sub

sub _onitemSpacing()
    if m.top.itemSpacing > 0 then
        _redrawButtonAtLable()
    end if
end sub

sub _onButtonUri()
    m._backgroundPoster.uri = _getBackgroundUri()
end sub

sub _onButtonBlendColor()
    m._backgroundPoster.blendColor = _getBackgroundBlendColor()
end sub

sub _onIconWidth()
    if m.top.iconWidth > 0 and m._icon <> invalid then
        m._icon.width = m.top.iconWidth
        m._iconWidth = m.top.iconWidth
        _redrawButtonAtLable()
    end if
end sub

sub _onIconHeight()
    if m.top.iconHeight > 0 and m._icon <> invalid then
        m._icon.height = m.top.iconHeight
        m._iconHeight = m.top.iconHeight
        _redrawButton()
    end if
end sub

sub _onIconHorizAlign()
    _setItemsTranslations()
end sub

sub _onIconUri(event)
    value = event.getData()
    if value <> "" and value <> invalid then
        _initIcon()
        m._icon.uri = _getIconUri()
        _redrawButtonAtLable()
    end if
end sub

sub _onIconBlendColor()
    if m._icon <> invalid then m._icon.blendColor = _getIconBlendColor()
end sub

sub _onText()
    if m.top.text <> "" and m.top.text <> invalid then
        _initLabel()
        m._label.text = m.top.text
        _defineLabelGeometry()
        _redrawButton()
    end if
end sub

sub _onLineSpacing()
    if m._label <> invalid then
        m._label.lineSpacing = m.top.lineSpacing
        _defineLabelGeometry()
        _redrawButton()
    end if
end sub

sub _onTextHorizAlign()
    if m._label <> invalid then m._label.horizAlign = m.top.textHorizAlign
end sub

sub _onTextColor()
    if m._label <> invalid then m._label.color = _getLableColor()
end sub

sub _onFontSize()
    if m._label <> invalid and m.top.fontSize > 0 then
        m._label.font.size = m.top.fontSize
        _defineLabelGeometry()
        _redrawButton()
    end if
end sub

sub _onFontUri()
    if m._label <> invalid then
        m._label.font.uri = m.top.fontUri
        _defineLabelGeometry()
        _redrawButton()
    end if
end sub

sub _onIconLabelOrder()
    _setItemsTranslations()
end sub

sub _onLayoutDirection()
    if m._label <> invalid then _defineLabelGeometry()
    _redrawButton()
end sub
' ===============================================================================================

function _maxOfThree(x1, x2, x3 as float) as float
    result = x1
    if x2 > result then result = x2
    if x3 > result then result = x3
    return result
end function

function onKeyEvent(key as string, press as boolean) as boolean
    handled = false
    if press and key = "OK" then
        m.top.buttonSelected = true
        handled = true
    end if
    return handled
end function
