sub init()
    _init()
end sub

sub _init()
    _setupBackground()
end sub

function _setupBackground()
    backgroundImage = _getBackgroundImageURI()
    if PAType().IsValid(backgroundImage)
        fields = {
            width: 1920
            height: 1080
            uri: backgroundImage
        }
        if PAType().IsInvalid(m._backgroundPoster)
            m._backgroundPoster = CreateObject("roSGnode", "Poster")
        end if
        m._backgroundPoster.update(fields)
        m.top.insertChild(m._backgroundPoster, 0)
    else
        backgroundColor = _getBackgroundColor()
        if PAType().IsValid(backgroundColor)
            if PAType().IsInvalid(m._backgroundRectangle)
                m._backgroundRectangle = CreateObject("roSGnode", "Rectangle")
            end if
            fields = {
                width: 1920
                height: 1080
                color: backgroundColor
            }
            m._backgroundRectangle.update(fields)
            m.top.insertChild(m._backgroundRectangle, 0)
        end if
    end if
end function

function _getBackgroundColor() as dynamic
    return "0x4e4e4e"
end function

function _getBackgroundImageURI() as dynamic
    return invalid
end function

sub showActivityIndicator()
    m.top.getScene().callFunc("showLoadingIndicator", true)
end sub

sub hideActivityIndicator()
    m.top.getScene().callFunc("showLoadingIndicator", false)
end sub