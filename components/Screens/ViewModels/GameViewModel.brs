sub init()
   m.model = CreateObject("roSGNode", "GameModel")
end sub


function evaluate(number as string) as string
	if PAType().IsEmptyString(number)
		return "Try to guess a number!"
	end if
	
	strNum = number.Trim()
	prot = CreateObject("roRegex", "^[0-9]+$", "")
	if not prot.isMatch(strNum) then
		return "Enter digits only"
	end if

	intNumber = number.Trim().ToInt()
	target = m.model.callFunc("getTarget")
	if intNumber > target then
		return "The number is higher than target!"	
	else if intNumber < target then
		return "The number is lower than target!"
	else	
		return "Correct! Press Restart for a new round."
	end if
end function

sub restart()
   m.model.callFunc("newTarget")
end sub
