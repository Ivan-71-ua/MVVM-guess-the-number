sub init()
	m.keyboardDialog = m.top.findNode("kbd")
	m.viewModel = CreateObject("roSGNode", "GameViewModel")
	m.keyboardDialog.buttons = ["Restart", "Exit"]
	
	m.keyboardDialog.observeFieldScoped("text", "onKeyboardTextChanged")
	m.keyboardDialog.observeFieldScoped("buttonSelected", "onDialogButtonSelected")
end sub

sub screenWillAppear()
	m.keyboardDialog.title = m.viewModel.callFunc("evaluate", m.keyboardDialog.text)
end sub

sub screenDidAppear()
end sub

sub screenWillDisappear()
end sub

sub screenDidDisappear()
end sub

sub onDialogButtonSelected(e as object)
	idx = e.getData()
	if idx = 0 then 
		m.keyboardDialog.text = ""
		m.viewModel.callFunc("restart")
	else if idx = 1 then
		popToRoot()
	end if
end sub

sub onKeyboardTextChanged(event as object)
	m.keyboardDialog.title = m.viewModel.callFunc("evaluate",  event.getData())
end sub


function _getBackgroundColor() as dynamic
   return "0x6f1ab1FF"
end function