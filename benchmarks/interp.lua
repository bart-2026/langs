kmovi=1
kmovr=2
kaddi=3
kaddr=4
kjmp=5
kjmplei=6
kjmpnei=7
kstop=8



-- 
-- tabledata opsx, aax, bbx, ccx =
-- !tabledata ops, aa, bb, cc =
-- 	(kmovi, x,	0,	0),
-- 	(kmovi,	n,	mx1,0),
-- 	(kmovi,	a,	0,	0),
-- 	(kmovi,	b,	1,	0),
-- 	(kmovi,	c,	1,	0),
-- 	(kmovi,	d,	0,	0),
-- 	(kjmplei,16,	n,	1),
-- 	(kaddr,	b,	b,	a),
-- 	(kmovr,	a,	c,	0),
-- 	(kmovr,	c,	b,	0),
-- 	(kaddi,	d,	d,	1),
-- 	(kjmpnei,8,	d, mx1),
-- 	(kmovr,	x,	b,	0),
-- 	(kstop,	0,	0,	0),
-- 	(kmovI,	x,	999,	0),
-- 	(kstop,	0,	0,	0),
-- end

function runprog()
	mx = 90
	mx1 = mx-1

	x=6
	n=1
	a=2
	b=3
	c=4
	d=5

	ops={kmovi, kmovi, kmovi, kmovi, kmovi, kmovi,
	     kjmplei,kaddr,kmovr, kmovr, kaddi,kjmpnei,kmovr,kstop, kmovi,kstop}
	aa={x,n,a,b,c,d,16,b,a,c,d,8,x,9,x,0}
	bb={0,mx1,0,1,1,0,n,b,c,b,d,d,b,0,999,0}
	cc={0,0,0,0,0,0,1,a,0,0,1,mx1,0,0,0,0}

	regs={0,0,0,0,0, 0,0,0,0,0}

	pc=1

	while true do
		op=ops[pc]

		if op == kmovi then
			regs[aa[pc]]=bb[pc]
			pc=pc+1

		elseif op == kmovr then
			regs[aa[pc]]=regs[bb[pc]]
			pc=pc+1

		elseif op == kjmplei then
			if regs[bb[pc]]<=cc[pc] then
				pc=aa[pc]
			else
				pc=pc+1
			end

		elseif op == kjmpnei then
			if regs[bb[pc]]~=cc[pc] then
				pc=aa[pc]
			else
				pc=pc+1
			end

		elseif op == kaddr then
			regs[aa[pc]]=regs[bb[pc]]+regs[cc[pc]]
			pc=pc+1

		elseif op == kaddi then
			regs[aa[pc]]=regs[bb[pc]]+cc[pc]
			pc=pc+1

		elseif op == kstop then
			break
		else
			print("Op not ready", op)
			return 0
		end
	end

	return regs[x]

end

for i=1,40000 do
	f=runprog()
end

print(f)
