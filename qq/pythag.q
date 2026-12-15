proc start=
int n:=500, count:=0

for a:=1 to n do
	for b:=a to n do
		for c:=b to n*2 do
			if sqr a +sqr b= sqr c then
				++count
			fi
		od
	od
od

cpl "Count=",count

end
