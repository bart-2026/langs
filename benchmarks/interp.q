enumdata opcodenames =
	(kmovi,		$),
	(kmovr,		$),
	(kaddi,		$),
	(kaddr,		$),
	(kjmp,		$),
	(kjmplei,	$),
	(kjmpnei,	$),
	(kstop,		$),
end

record ins =
	var opcode
	var a, b, c
end

const mx = 90
const mx1 = mx-1

!macro r0=regs[0]
!macro r1=regs[1]
!macro r2=regs[2]
!macro r3=regs[3]
!macro r4=regs[4]
!macro r5=regs[5]

macro x=6
macro n=1
macro a=2
macro b=3
macro c=4
macro d=5


tabledata opsx, aax, bbx, ccx =
!tabledata ops, aa, bb, cc =
	(kmovi, x,	0,	0),
	(kmovi,	n,	mx1,0),
	(kmovi,	a,	0,	0),
	(kmovi,	b,	1,	0),
	(kmovi,	c,	1,	0),
	(kmovi,	d,	0,	0),
	(kjmplei,16,	n,	1),
	(kaddr,	b,	b,	a),
	(kmovr,	a,	c,	0),
	(kmovr,	c,	b,	0),
	(kaddi,	d,	d,	1),
	(kjmpnei,8,	d, mx1),
	(kmovr,	x,	b,	0),
	(kstop,	0,	0,	0),
	(kmovI,	x,	999,	0),
	(kstop,	0,	0,	0),
end

func runprog=
	regs:=(0,)*10


	ops:=opsx
	aa:=aax
	bb:=bbx
	cc:=ccx

	pc:=1

	doswitch ops[pc]
!	docase ops[pc]
	when kmovi then
		regs[aa[pc]]:=bb[pc]
		++pc

	when kmovr then
		regs[aa[pc]]:=regs[bb[pc]]
		++pc

	when kjmplei then
		if regs[bb[pc]]<=cc[pc] then
			pc:=aa[pc]
		else
			++pc
		end

	when kjmpnei then
		if regs[bb[pc]]<>cc[pc] then
			pc:=aa[pc]
		else
			++pc
		end

	when kaddr then
		regs[aa[pc]]:=regs[bb[pc]]+regs[cc[pc]]
		++pc

	when kaddi then
		regs[aa[pc]]:=regs[bb[pc]]+cc[pc]
		++pc

	when kstop then
		exit
	else
		abortprogram("Op not ready")
	end

	return regs[x]

end

proc main=
!	int f

!	to 100'000 do
	to 40'000 do
		f:=runprog()
	end

	println f
	cpl
end
