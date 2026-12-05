def main(size):
	data=[0,]
	for i in range(1, size+1):
	 	data.append(str((size-i+1) ^ 654321))
	#end

	isort(data, 1, size)

	for i in range(1,size+1):
		if i<10 or i>(size-10):
	 	 	print(i, data[i])
		#end
	#end

#end

def isort(a, ll, rr):
	i=ll
	j=rr

	pivot=a[(ll+rr)//2]

	while 1:
		while pivot>a[i] and i<rr: i=i+1
		while pivot<a[j] and j>ll: j=j-1

		if i<=j:
			t=a[i]; a[i]=a[j]; a[j]=t
			i=i+1
			j=j-1
		#end
		if i>j:
			break
		#end
	#end

	if ll<j: isort(a, ll, j) #end
	if i<rr: isort(a, i, rr) #end
#end

main(1000000)
