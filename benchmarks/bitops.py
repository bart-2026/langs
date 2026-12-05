def bitsinbyte(b):
	m=1
	c=0
	while m<256:
		if b & m: c+=1
#		m <<=1
		m = m<<1
	return c

def main():
	n=0
	for x in range(17500):
		for y in range(256):
			n=n+bitsinbyte(y)
	print(n)

main()
	
