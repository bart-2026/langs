function nsieve(m)
	flags={}

	for i=1,m+1 do
		flags[i]=1
	end

	count=0
	for i=3,m do
		if flags[i]==1 then
			count=count+1
			j=i+i

-- 			while j<=m do
			for j=i+i,m,i do
				if flags[j]==1 then
					flags[j]=0
				end
-- 				j=j+i
			end
		end
	end

	print("Primes up to",m,":",count)

end

nsieve(5000000)
