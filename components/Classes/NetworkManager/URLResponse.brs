sub initModelWithData(responseAssoc as dynamic)
    if PAType().IsAssociativeArray(responseAssoc) then
        m.top.response = responseAssoc
        m.top.isSuccess = responseAssoc.isSuccess
    else
        m.top.isSuccess = false
        throw {
            message: "Invalid responseAssoc passed to initWithUrlEvent. Expected an associative array."
        }
    end if
end sub
