import sys

def ack(m,n):
	if m==0:
		return n+1
	elif n==0:
		return ack(m-1, 1)
	else:
		return ack(m-1, ack(m, n-1))
	#end
#end

sys.setrecursionlimit(10000)

print(ack(3,10))
