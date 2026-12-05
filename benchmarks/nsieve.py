def nsieve(m):
	flags=[1,]*(m+2)

#	for i in range(1, m+2):
#		flags[i]=1
#	#end

	count=0
	for i in range(3, m+1):
		if flags[i]==1:
			count=count+1
			j=i+i

			for j in range(i+i, m+1, i):
				if flags[j]==1:
					flags[j]=0
				#end
				j=j+i
			#end
		#end
	#end

	print("Primes up to",m,":",count)

#end

nsieve(5000000)
