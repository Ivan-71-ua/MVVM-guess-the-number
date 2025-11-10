sub init()
	m.btnStart = m.top.findNode("btnStart")
	m.btnExit = m.top.findNode("btnExit")
	_setupButton(m.btnStart, "Start Game")
	_setupButton(m.btnExit, "Exit Channel")
	m.btnStart.observeFieldScoped("buttonSelected", "onStart")
	m.btnExit.observeFieldScoped("buttonSelected", "onExit")
end sub

sub onStart()
	game = CreateObject("roSGNode", "GameScreen")
	show(game)
end sub

sub onExit()
	m.top.getScene().exitApp = true
end sub


function _getBackgroundColor() as dynamic
   return "0x6f1ab1FF"
end function

sub _setupButton(btn as object, text as string)
	if btn = invalid then return
	btn.setFields({
		text: text
		textColorFocused: "0x000000FF"
		textColorUnfocused: "0x000000FF"
		textColor: "0x000000FF"
		buttonUriFocused: "pkg:/images/common/button_focused.png"
		buttonUriUnfocused: "pkg:/images/common/button_normal.png"
		layoutDirection: "horiz"
		itemSpacing: 5
		fontSize: 19
		focusable: true
	})
end sub