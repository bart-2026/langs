def main():
	maxn=0
	maxsteps=0

	for i in range(1,300001):
		steps=0
		n=i
		while n>1:
			if (n&1)==1:
				n=3*n+1
			else:
				n=n//2
			#end
			steps=steps+1
		#end

		if steps>maxsteps:
			maxsteps=steps
			maxn=i
			print(i, steps)
		#end
	#end
#end

main()
