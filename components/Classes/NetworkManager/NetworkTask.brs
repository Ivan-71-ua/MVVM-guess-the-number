sub init()
    m.top.functionName = "_sendRequest"
end sub

function _sendRequest()
    request = m.top.request
    if request = invalid then return invalid
    url = request.callFunc("getUrl")
    body = request.callFunc("getBodyString")
    headers = request.callFunc("getHeaders")
    if request.method = API().method.GET
        responseModel = getRequest(url, headers)
    else
        responseModel = postRequest(url, body, headers, request.method)
    end if
    m.top.response = responseModel.response
end function

function getRequest(url, headers = invalid,  method = "POST") as object
    http = CreateObject("roUrlTransfer")
    port = CreateObject("roMessagePort")
    http.SetPort(port)
    http.setURL(url)

    http.EnableEncodings(true)
    http.SetCertificatesFile("common:/certs/ca-bundle.crt")
    http.InitClientCertificates()

    httpHeaders = {}
    if headers <> invalid
        httpHeaders.Append(headers)
    end if
    http.SetHeaders(httpHeaders)

    if http.AsyncGetToString()
        while true
            urlEvent = Wait (m.top.requestTimeOut, http.GetPort())
            if Type (urlEvent) = "roUrlEvent"
                
                statusCode = urlEvent.GetResponseCode()
                responseDataString = urlEvent.GetString()
                responseData = invalid
                failureReason = invalid
                if responseDataString <> invalid and responseDataString <> ""
                    responseData = ParseJson(responseDataString)
                else
                    failureReason = urlEvent.GetFailureReason()
                end if
                responseAssoc = {
                    statusCode: statusCode
                    failureReason: failureReason
                    data: responseData
                    isSuccess: statusCode >= 200 and statusCode < 400
                }

                responseModel = CreateObject("roSGNode", "URLResponse")

                try
                    responseModel.callFunc("initModelWithData", responseAssoc)

                    #if LOG_REQUEST_ENABLED
                        ? ""
                        ? "====================== " + method + " ========================== "
                        ? "URL: " url
                        ? ""
                        ? "HEADERS: " httpHeaders
                        ? "=================================================== "
                        ? ""
                        ? "RESPONSE CODE: " responseModel.response.statusCode
                        ? "=================================================== "
                        ? ""
                        ? "RESPONSE: " responseModel.response.data
                        ? "=================================================== "
                        ? ""
                    #end if
                catch error
                    ? "Error in initWithUrlEvent: " error.message
                end try
                
                return responseModel
            else if Type (urlEvent) = "Invalid"
                http.AsyncCancel()
                return invalid
            end if
        end while
    end if
end function

function postRequest(url, stringBody, headers = invalid, method = "POST")
    http = CreateObject("roUrlTransfer")
    http.RetainBodyOnError(true)
    port = CreateObject("roMessagePort")
    http.SetPort(port)
    http.SetRequest(method)
    http.SetCertificatesFile("common:/certs/ca-bundle.crt")
    http.InitClientCertificates()
    http.setURL(url)
    http.EnableEncodings(true)
    httpHeaders = {}
    if headers <> invalid
        httpHeaders.Append(headers)
    end if
    http.SetHeaders(httpHeaders)


    if http.AsyncPostFromString(stringBody) then
        urlEvent = Wait(m.top.requestTimeOut, http.GetPort())
        if Type(urlEvent) = "roUrlEvent" then
            
            statusCode = urlEvent.GetResponseCode()
            responseDataString = urlEvent.GetString()
            responseData = invalid
            failureReason = invalid
            if responseDataString <> invalid and responseDataString <> ""
                responseData = ParseJson(responseDataString)
            else
                failureReason = urlEvent.GetFailureReason()
            end if
            responseAssoc = {
                statusCode: statusCode
                failureReason: failureReason
                data: responseData
                isSuccess: statusCode >= 200 and statusCode < 400
            }

            responseModel = CreateObject("roSGNode", "URLResponse")
        
            try
                responseModel.callFunc("initModelWithData", responseAssoc)

                #if LOG_REQUEST_ENABLED
                    ? ""
                    ? "====================== " + method + " ========================== "
                    ? "URL: " url
                    ? ""
                    ? "BODY: " stringBody
                    ? ""
                    ? "HEADERS: " httpHeaders
                    ? "=================================================== "
                    ? ""
                    ? "RESPONSE CODE: " responseModel.response.statusCode
                    ? "=================================================== "
                    ? ""
                    ? "RESPONSE: " responseModel.response.data
                    ? "=================================================== "
                    ? ""
                #end if

            catch error
                ? "Error in initWithUrlEvent: " error.message
            end try

            return responseModel
        else if Type (urlEvent) = "Invalid"
            http.AsyncCancel()
            return invalid
        end if
    end if
end function