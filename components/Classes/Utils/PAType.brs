' ******************************************************
' Type check
' ******************************************************

function PAType()
    _isXmlElement = function(value as dynamic) as boolean
        return PAType().isValid(value) and GetInterface(value, "ifXMLElement") <> invalid
    end function

    _isFunction = function(value as dynamic) as boolean
        return PAType().IsValid(value) and GetInterface(value, "ifFunction") <> invalid
    end function

    _isBoolean = function(value as dynamic) as boolean
        return PAType().IsValid(value) and GetInterface(value, "ifBoolean") <> invalid
    end function

    _isNumber = function(value as dynamic) as boolean
        return PAType().IsValid(value) and (PAType().IsInteger(value) or PAType().IsDouble(value) or PAType().IsFloat(value))
    end function

    _isInteger = function(value as dynamic) as boolean
        return PAType().IsValid(value) and GetInterface(value, "ifInt") <> invalid and (Type(value) = "roInt" or Type(value) = "roInteger" or Type(value) = "Integer")
    end function

    _isFloat = function(value as dynamic) as boolean
        return PAType().IsValid(value) and (GetInterface(value, "ifFloat") <> invalid or (Type(value) = "roFloat" or Type(value) = "Float"))
    end function

    _isDouble = function(value as dynamic) as boolean
        return PAType().IsValid(value) and (GetInterface(value, "ifDouble") <> invalid or (Type(value) = "roDouble" or Type(value) = "roIntrinsicDouble" or Type(value) = "Double"))
    end function

    _isList = function(value as dynamic) as boolean
        return PAType().IsValid(value) and GetInterface(value, "ifList") <> invalid
    end function

    _isArray = function(value as dynamic) as boolean
        return PAType().IsValid(value) and Type(value) = "roArray"
    end function

    _isNonEmptyArray = function(value as dynamic) as boolean
        return PAType().IsArray(value) and value.count() > 0
    end function

    _isAssociativeArray = function(value as dynamic) as boolean
        return PAType().IsValid(value) and Type(value) = "roAssociativeArray"
    end function

    _isNonEmptyAssociativeArray = function(value as dynamic) as boolean
        return PAType().IsAssociativeArray(value) and value.count() > 0
    end function

    _isString = function(value as dynamic) as boolean
        return PAType().IsValid(value) and GetInterface(value, "ifString") <> invalid
    end function

    _isNonEmptyString = function(value as dynamic) as boolean
        return PAType().IsString(value) and value <> ""
    end function

    _isEmptyString = function(value as dynamic) as boolean
        if not PAType().IsString(value) then return false
        value = value.Trim()
        return Len(value) = 0
    end function

    _isDateTime = function(value as dynamic) as boolean
        return PAType().IsValid(value) and (GetInterface(value, "ifDateTime") <> invalid or Type(value) = "roDateTime")
    end function

    _isSGNode = function(value as dynamic) as boolean
        return PAType().IsValid(value) and (GetInterface(value, "ifSGNodeField") <> invalid or Type(value) = "roSGNode")
    end function

    _isToStringConvertible = function(variable as dynamic) as boolean
        if Type(variable) = "roInt" or Type(variable) = "roInteger" or Type(variable) = "roFloat" or Type(variable) = "Float" then return true
        if Type(variable) = "roBoolean" or Type(variable) = "Boolean" then return true
        if Type(variable) = "roString" or Type(variable) = "String" then return true
        return false
    end function

    _isValid = function(value as dynamic) as boolean
        return Type(value) <> "<uninitialized>" and value <> invalid
    end function

    _isInvalid = function(value as dynamic) as boolean
        return not PAType().isValid(value)
    end function

    return {
        IsXmlElement: _isXmlElement
        IsFunction: _isFunction
        IsBoolean: _isBoolean
        IsNumber: _isNumber
        IsInteger: _isInteger
        IsFloat: _isFloat
        IsDouble: _isDouble
        IsList: _isList
        IsArray: _isArray
        IsNonEmptyArray: _isNonEmptyArray
        IsAssociativeArray: _isAssociativeArray
        IsNonEmptyAssociativeArray: _isNonEmptyAssociativeArray
        IsString: _isString
        IsNonEmptyString: _isNonEmptyString
        IsEmptyString: _isEmptyString
        IsDateTime: _isDateTime
        IsSGNode: _isSGNode
        IsToStringConvertible: _isToStringConvertible
        IsValid: _isValid
        IsInvalid: _isInvalid
    }
end function
