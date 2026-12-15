!import locsys

func binsearch(a,length,key)=

low:=1; high:=length-1
while high>low do
	middle:=low+(high-low)>>1
	if key=a[middle] then
		return middle
	elsif key>a[middle] then
		low:=middle+1
	else
		high:=middle
	fi
od
return -1
end

proc start=
n:=330

data:=(0,)*n

for i:=1 to n do data[i]:=2*i+1 od

sum:=binsearch(data,1,data[1])

for length:=1 to n do
	for step:=1 to length do
		key:=0
		length2:=length+length
		while key<=length2 do
!			sum+:=binsearch(data,length,key)
!			key+:=step
			sum:=sum+binsearch(data,length,key)
			key:=key+step
		od
	od
od
println "Sum=",sum

end
