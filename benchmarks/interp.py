kmovi=1
kmovr=2
kaddi=3
kaddr=4
kjmp=5
kjmplei=6
kjmpnei=7
kstop=8

def runprog():
	mx = 90
	mx1 = mx-1

	x=6
	n=1
	a=2
	b=3
	c=4
	d=5

	ops=[0,kmovi, kmovi, kmovi, kmovi, kmovi, kmovi,
	     kjmplei,kaddr,kmovr, kmovr, kaddi,kjmpnei,kmovr,kstop, kmovi,kstop]
	aa=[0, x,n,a,b,c,d,16,b,a,c,d,8,x,9,x,0]
	bb=[0, 0,mx1,0,1,1,0,n,b,c,b,d,d,b,0,999,0]
	cc=[0, 0,0,0,0,0,0,1,a,0,0,1,mx1,0,0,0,0]

	regs=[0, 0,0,0,0,0, 0,0,0,0,0]

	pc=1

	while 1:
		op=ops[pc]

		if op == kmovi:
			regs[aa[pc]]=bb[pc]
			pc=pc+1

		elif op == kmovr:
			regs[aa[pc]]=regs[bb[pc]]
			pc=pc+1

		elif op == kjmplei:
			if regs[bb[pc]]<=cc[pc]:
				pc=aa[pc]
			else:
				pc=pc+1
			#end

		elif op == kjmpnei:
			if regs[bb[pc]]!=cc[pc]:
				pc=aa[pc]
			else:
				pc=pc+1
			#end

		elif op == kaddr:
			regs[aa[pc]]=regs[bb[pc]]+regs[cc[pc]]
			pc=pc+1

		elif op == kaddi:
			regs[aa[pc]]=regs[bb[pc]]+cc[pc]
			pc=pc+1

		elif op == kstop:
			break
		else:
			print("Op not ready", op)
			return 0
		#end
	#end

	return regs[x]
#end

for i in range(0,40000):
	f=runprog()
#end

print(f)


