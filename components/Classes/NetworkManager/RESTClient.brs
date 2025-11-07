function API() as object
    if m._API_OBJECT = invalid
        m._API_OBJECT = {
            baseURL: "https://gorest.co.in"

            'ex:
            getTestUsers: function()
                return API().baseURL + "/public/v2/users"
            end function

            method: {
                GET: "GET"
                POST: "POST"
                DELETE: "DELETE"
            }
        }
    end if
    return m._API_OBJECT
end function

function RESTClient() as object
    this = m._restInstanse
    if this = invalid

        this = {
            private: {
                taskQueue: {}
                callbackHandlers: {}
            }
            send: function(request as object, responseHandler)
                networkTask = CreateObject("roSGNode", "NetworkTask")
                networkTask.ObserveFieldScoped("response", "_privateResponseHandler")
                networkTask.setFields({
                    "id": request.id
                    "request": request
                    "control": "RUN"
                })
                privateClient = m.private
                privateClient.callbackHandlers.addReplace(request.id, responseHandler)
                privateClient.taskQueue.addReplace(request.id, networkTask)
            end function
        }
        m._restInstanse = this
    end if
    return this
end function

function _privateResponseHandler(event)
    data = event.getData()
    requestID = event.getNode()
    privateClient = RESTClient().private
    handler = privateClient.callbackHandlers[requestID]
    ? "privateClient.taskQueue: " privateClient.taskQueue
    if handler <> invalid
        handler(data)
        privateClient.taskQueue.Delete(requestID)
        privateClient.callbackHandlers.Delete(requestID)
    end if
end function