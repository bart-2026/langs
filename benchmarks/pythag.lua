function main()
n=500

count=0

for a=1,n do
	for b=a,n do
		for c=b,n*2 do
			if a*a+b*b==c*c then
				count=count+1
			end
		end
	end
end

print("Count=",count)
end

main()
