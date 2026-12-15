enumdata opcodenames =
	(kadd,		$),
	(kneg, 		$),
	(kmul, 		$),
	(kdivd, 	$),
	(kremd, 	$),
	(kdiv2, 	$),
	(krem2, 	$),
	(keqli, 	$),
	(kneqi, 	$),
	(klssi,		$),
	(kleqi, 	$),
	(kgtri, 	$),
	(kgeqi, 	$),
	(kdupl, 	$),
	(kswap, 	$),
	(kandb, 	$),
	(korb,		$),
	(kload, 	$),
	(kstor, 	$),
	(khalt, 	$),
	(kwri, 		$),
	(kwrc, 		$),
	(kwrl, 		$),
	(krdi, 		$),
	(krdc, 		$),
	(krdl, 		$),
	(keol,		$),

	(kldc, 		$),		!instrs from here on have an inline operand
	(kldla, 	$),
	(kldl, 		$),
	(kldg, 		$),
	(kstl, 		$),
	(kstg, 		$),
	(kmove, 	$),
	(kcopy, 	$),
	(kaddc, 	$),
	(kmulc,		$),
	(kjump, 	$),
	(kjumpz, 	$),
	(kcall, 	$),
	(kadjs, 	$),
	(ksets, 	$),
	(kexit,		$),
end


var code=(0:	kjump,        38,     ! 0
	kldl,          1,     ! 2
	kldc,          3,     ! 4
	klssi,         0,     ! 6
	kjumpz,       16,     ! 8
	kldc,          1,     ! 10
	kstl,          3,     ! 12
	kjump,        36,     ! 14
	kldc,          0,     ! 16
	kldl,          2,     ! 18
	kaddc,        -1,     ! 20
	kcall,         2,     ! 22
	kldc,          0,     ! 24
	kldl,          3,     ! 26
	kaddc,        -2,     ! 28
	kcall,         2,     ! 30
	kadd,          0,     ! 32
	kstl,          3,     ! 34
	kexit,         2,     ! 36
	ksets,      1000,     ! 38
	kldc,          1,     ! 40
	kstg,       1000,     ! 42

	kldc,         28,     ! 44
!	kldc,         30,     ! 44
!	kldc,         36,     ! 44

	kdupl,         0,     ! 46
	kldg,       1000,     ! 48
	kgeqi,         0,     ! 50
	kjumpz,       92,     ! 52
	kldg,       1000,     ! 54
	kldc,          8,     ! 56
	kwri,          0,     ! 58
	kldc,         32,     ! 60
	kwrc,          0,     ! 62
	kldc,          0,     ! 64
	kldg,       1000,     ! 66
	kcall,         2,     ! 68
	kldc,          8,     ! 70
	kwri,          0,     ! 72
	kwrl,          0,     ! 74
	kdupl,         0,     ! 76
	kldg,       1000,     ! 78
	kneqi,         0,     ! 80
	kjumpz,       92,     ! 82
	kldg,       1000,     ! 84
	kaddc,         1,     ! 86
	kstg,       1000,     ! 88
	kjump,        54,     ! 90
	kadjs,         1,     ! 92
	khalt,         0,     ! 94
)

!var code = (0:\			!while
!	ksets,       996,     ! 0
!	kldc,          0,     ! 2
!	kstg,        996,     ! 4
!	kldg,        996,     ! 6
!	kldc,      3000000,     ! 8
!	klssi,         0,     ! 10
!	kjumpz,       22,     ! 12
!	kldg,        996,     ! 14
!	kaddc,         1,     ! 16
!	kstg,        996,     ! 18
!	kjump,         6,     ! 20
!	kldg,        996,     ! 22
!	kldc,          8,     ! 24
!	kwri,          0,     ! 26
!	kwrl,          0,     ! 28
!	khalt,         0,     ! 30
!)
!

proc main =
!for i,x in opcodenames do
!	println x,"=",i
!od
!stop
!



	interpret()
	println
	println
end
 
proc error(mess)=
	println "Runime error",mess
	stop 1
end

!var m=new(list,0..1000,0)
proc interpret =
	var pc, sp, ia, c,k,j,n
	var m:=new(list,0..1000,0)

	pc:=0


!	doswitch ia:=code[pc+1]; pc+:=2; code[pc-2]
!	doswitch ++pc; ia:=code[pc]; ++pc; code[pc-2]
	doswitch op:=code[pc]; ia:=code[pc+1]; pc:=pc+2; op
	when kadd  then
		++sp
		m[sp]:=m[sp]+m[sp-1]

	when kneg  then
		m[sp]:=-m[sp]

	when kmul  then
		m[sp+1]:=m[sp+1]*m[sp]
		++sp

	when kdivd then
		m[sp+1]:=m[sp+1] / m[sp]
		++sp

	when kremd then
		m[sp+1]:=m[sp+1] rem m[sp]
		++sp

	when kdiv2 then
		m[sp]:=m[sp] % 2

	when krem2 then
		m[sp]:=m[sp] rem 2

	when keqli then
		m[sp+1]:=m[sp+1]=m[sp]
		++sp

	when kneqi then
		++sp
		if m[sp]<>m[sp-1] then
			m[sp]:=1
		else
			m[sp]:=0
		fi
!		m[sp]:=m[sp]<>m[sp-1]

	when klssi then
		++sp
		if m[sp]<m[sp-1] then
			m[sp]:=1
		else
			m[sp]:=0
		fi

	when kleqi then
		m[sp+1]:=m[sp+1]<=m[sp]
		++sp

	when kgtri then
		m[sp+1]:=m[sp+1]>m[sp]
		++sp

	when kgeqi then
		m[sp+1]:=m[sp+1]>=m[sp]
		++sp

	when kdupl then
		--sp
		m[sp]:=m[sp+1]

	when kswap then
		swap(m[sp], m[sp+1])

	when kandb then
		if m[sp]=0 then	m[sp+1]:=0 fi
		++sp

	when korb  then
		if m[sp]=1 then m[sp+1]:=1 fi
		++sp

	when kload then
		m[sp]:=m[m[sp]]

	when kstor then
		m[m[sp]]:=m[sp+1]
		sp+:=2

	when khalt then
		exit

	when kwri  then
		print m[sp+1]:"8 jr"
		sp+:=2

	when kwrc  then
		print chr(m[sp])
		++sp

	when kwrl  then
		println

	when krdi  then
		read m[m[sp]]
		++sp

	when krdc  then
		m[m[sp]]:=c
		++sp

	when krdl  then
		error("RDL")

	when keol  then
		--sp
		error("eol")

	when kldc  then
		--sp
		m[sp]:=ia

	when kldla then
		--sp
		m[sp]:=sp+1+ia

	when kldl  then
		--sp
		m[sp]:=m[sp+1+ia]

	when kldg  then
		--sp
		m[sp]:=m[ia]

	when kstl  then
		m[sp+ia]:=m[sp]
		++sp

	when kstg  then
		m[ia]:=m[sp]
		++sp

	when kmove then
		k:=m[sp]
		j:=m[sp+1]
		sp+:=2
		n:=ia
		repeat --n; m[k+n]:=m[j+n] until n=0

	when kcopy then
		j:=m[sp]
		n:=ia
		sp:=sp-n+1
		repeat --n; m[sp+n]:=m[j+n] until n=0

	when kaddc then
		m[sp]:=m[sp]+ia

	when kmulc then
		m[sp]:=m[sp]*ia

	when kjump then
		pc:=ia

	when kjumpz then
		unless m[sp] then pc:=ia end
		++sp

	when kcall then
		--sp
		m[sp]:=pc
		pc:=ia

	when kadjs then
		sp:=sp+ia

	when ksets then
		sp:=ia

	when kexit then
		pc:=m[sp]
		sp:=sp+ia
	end

end

