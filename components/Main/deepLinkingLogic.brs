function IsDeepLinking(args as object)
    return args <> invalid and args.mediaType <> invalid and args.mediaType <> "" and args.contentId <> invalid and args.contentId <> ""
end function

sub SaveDeepLinkingToPerform(args as object)
    m._deepLinkArguments = {
        contentId: args.contentId
        mediaType: args.mediaType
    }
end sub

function PerformSavedDeepLink() as boolean
    if PAType().IsValid(m._deepLinkArguments)
        return PerformDeepLinking(m._deepLinkArguments)
    end if
    return false
end function

function PerformDeepLinking(arguments as object) as boolean
    handled = false

    return handled
end function

sub RunInputTask()
    m._InputTask = createObject("roSgNode", "inputTask")
    m._InputTask.observefield("inputData", "_handleInputEvent")
    m._InputTask.control = "RUN"
end sub

sub _handleInputEvent(event)
    arguments = event.getData()
    _performInputDeepLinking(arguments)
end sub

sub _performInputDeepLinking(args as object)
    arguments = {
        contentId: args.id
        mediaType: args.type
    }
    if IsDeepLinking(arguments)
        PerformDeepLinking(arguments)
    end if
end sub