func bitsinbyte(int bint)=

	int m:=1
	int c:=0
	while m<256 do
		if b iand m then ++c fi
!		m:=m<<1
		m<<:=1
	od
	return c
end

proc main=
	int n,x,y
	n:=0
	to 50 do
		for x:=1 to 350 do
			for y:=0 to 255 do
				n:=n+bitsinbyte(y)
			od
		od
	od
	println "N=",n

end
