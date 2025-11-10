sub init()
	newTarget()
end sub

sub newTarget()
	m.top.target = Rnd(100)
	print("Generated new target: " + m.top.target.ToStr())
end sub

sub getTarget() as integer
	return m.top.target
end sub


