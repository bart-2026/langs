def binsearch(a, length, key):
	low=1; high=length-1

	while high>low:
		middle=low+(high-low)//2

		if key==a[middle]:
			return middle
		elif key>a[middle]:
			low=middle+1
		else:
			high=middle
		#end
	#end

	return -1
#end

def main():
	n=330
	data=[0]
	for i in range(1, n+1):
		data.append(i*2+1)
	#end

	sum=binsearch(data, 1, data[1])

	for length in range(1, n+1):
		for step in range(1, length+1):
			key=0
			length2=length*2
			while key<=length2:
				sum=sum+binsearch(data, length, key)
				key=key+step
			#end
		#end
	#end
	print("Sum", sum)

main()
