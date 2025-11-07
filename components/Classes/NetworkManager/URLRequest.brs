sub init()
    m.top.id = _getUID()
end sub

function getUrl() as string
    pathUrl = m.top.url
    pathUrl += getQuerryString()
    return pathUrl
end function

function getBodyString() as string
    bodyString = ""
    if m.top.bodyObject <> invalid
        jsonObject = m.top.bodyObject.jsonObject
        if jsonObject <> invalid
            bodyString = FormatJson(jsonObject)
        else
            throw {
                message: "Use format: { jsonObject: <object to send in body> }!"
            }
        end if
    end if
    return bodyString
end function

function getHeaders()
    headers = _getDefaultHeaders()
    if m.top.requestHeaders <> invalid
        headers.append(m.top.requestHeaders)
    end if
    return headers
end function

function getQuerryString()
    queryString = ""
    querryParams = {}
    if m.top.querryParams <> invalid
        queryString = "?"
        querryParams.append(m.top.querryParams)
    end if
    index = 0
    for each parmsPair in querryParams.Items()
        queryString += parmsPair.key + "=" + parmsPair.value
        if index < querryParams.count() - 1
            queryString += "&"
        end if
        index++
    end for
    return queryString
end function

function _getDefaultHeaders() as object
    headers = {}
    headers["Accept"] = "application/json"
    headers["Authorization"] = "Bearer 108eb191849502bd39977f260d097ef55304b4f0142c21be98b793fc9b4e431e"
    return headers
end function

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