function binsearch(a, length, key)
	low=1; high=length-1

	while high>low do
		middle=low+(high-low)//2

		if key==a[middle] then
			return middle
		elseif key>a[middle] then
			low=middle+1
		else
			high=middle
		end
	end

	return -1
end

n=330
data={}
for i=1,n do
	data[i]=i*2+1
end

sum=binsearch(data, 1, data[1])

for length=1,n do
	for step=1,length do
		key=0
		length2=length*2
		while key<=length2 do
			sum=sum+binsearch(data, length, key)
			key=key+step
		end
	end
end
print("Sum", sum)
