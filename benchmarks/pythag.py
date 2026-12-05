def main():
	n=500
	count=0

	for a in range(1, n+1):
		for b in range(a, n+1):
			for c in range(b, n*2+1):
				if a*a+b*b==c*c:
					count+=1
				#end
			#end
		#end
	#end

	print("Count=",count)

main()
