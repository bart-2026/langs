def matmul(n):
	a = [0,]*(n+1)
	b = [0,]*(n+1)
	for i in range(0, n):
		ra = [0,]*(n+1)
		rb = [0,]*(n+1)
		for j in range(0, n):
			ra[j + 1] = (i * 3 + j * 7) % 17
			rb[j + 1] = (i * 5 + j * 11) % 19
		#end
		a[i + 1] = ra
		b[i + 1] = rb
	#end

	total = 0
	for i in range(1, n+1):
		ai = a[i]
		for j in range(1, n+1):
			acc = 0
			for k in range(1, n+1):
				acc = acc + ai[k] * b[k][j]
			#end
			total = total + acc
		#end
	#end
	return total
#end

print(matmul(350))


