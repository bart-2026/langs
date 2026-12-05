function bitsinbyte(b)
	m=1
	c=0

	while m<256 do
		if b&1==1 then c=c+1 end
		m=m*2
	end
	return c
end

n=0
for k=1,50 do
	for x=1,350 do
		for y=1,255 do
			n=n+bitsinbyte(y)
		end
	end
end

print(n)
