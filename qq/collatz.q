proc main=
	int maxn, maxsteps, steps, n
	maxn:=0
	maxsteps:=0

!	for i to 10 million do
	for i to 300'000 do
		steps:=0
		n:=i
		while n>1 do
			n := (n.[0]| 3*n+1| n%2)
			++steps
		od

		if steps>maxsteps then
			maxsteps:=steps
			maxn:=i
			println i,steps
		fi
	od
	println

end
