local function main()
	maxn=0
	maxsteps=0

	for i=1,300000 do
		steps=0
		n=i
		while n>1 do
			if (n&1)==1 then
				n=3*n+1
			else
				n=n//2
			end
			steps=steps+1
		end

		if steps>maxsteps then
			maxsteps=steps
			maxn=i
			print(i, steps)
		end
	end
end

main()
