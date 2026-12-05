def main():
	for n in range(1, 30000):
		data=[0, 1971,51,28,100,22, 2008,10,26,40,5, 78,347,1,0,848, 9,100,701,2014,23, 8,4355,7,60,99]
		length=len(data)-1   # ignore 0th element

		while 1:
			swapped=0

			for i in range(1, length):
				if data[i]>data[i+1]:
					swapped=1
					t=data[i]
					data[i]=data[i+1]
					data[i+1]=t
				#end
			#end
			if swapped==0:
				break
			#end
		#end
	#end

	for i in range(1, length+1):
		print(data[i])
	#end
#end

main()
